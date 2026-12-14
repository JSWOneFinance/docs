#!/usr/bin/env bash
#
# build-docs.sh — Regenerate HTML from the AsciiDoc documentation.
#
# Output layout (relative to the docs root):
#   index.html               rendered from index.adoc (links point into generated/)
#   generated/<path>.html    every other .adoc file, same folder structure as the source
#
# Usage:
#   build-docs.sh [DOCS_ROOT]
#
# DOCS_ROOT defaults to the current directory and must contain index.adoc.
# Exit codes: 0 = success, 1 = render warnings/errors or broken links, 2 = setup problem.

set -euo pipefail

readonly OUT_DIR_NAME="generated"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log()   { printf '%s\n' "$*"; }
fail()  { printf 'ERROR: %s\n' "$1" >&2; exit "${2:-1}"; }

usage() {
  sed -n '3,14p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

check_prerequisites() {
  command -v asciidoctor >/dev/null 2>&1 \
    || fail "asciidoctor is not installed. Install it with 'brew install asciidoctor' or 'gem install asciidoctor'." 2
}

resolve_root() {
  local root="${1:-$PWD}"
  [[ -d "$root" ]] || fail "Docs root '$root' is not a directory." 2
  root="$(cd "$root" && pwd)"
  [[ -f "$root/index.adoc" ]] || fail "No index.adoc found in '$root'." 2
  printf '%s' "$root"
}

# Lists source .adoc files relative to the root, excluding index.adoc,
# the output folder, hidden folders, and node_modules.
list_sources() {
  find . -type f -name '*.adoc' \
    -not -path "./${OUT_DIR_NAME}/*" \
    -not -path './.*' \
    -not -path '*/node_modules/*' \
    -not -path './index.adoc' \
    | sed 's|^\./||' | sort
}

# Relative path from generated/<dir>/page.html back to the root index.html.
home_link_for_dir() {
  local dir="$1" prefix="../" part
  if [[ "$dir" != "." ]]; then
    IFS='/' read -r -a parts <<< "$dir"
    for part in "${parts[@]}"; do prefix+="../"; done
  fi
  printf '%sindex.html' "$prefix"
}

clean_output() {
  local root="$1" out="$1/${OUT_DIR_NAME}"
  # Guard: only ever delete the generated folder directly under the docs root.
  [[ "$out" == "$root/${OUT_DIR_NAME}" && -n "$root" ]] || fail "Refusing to clean unexpected path '$out'." 2
  rm -rf "$out"
  mkdir -p "$out"
}

render_index() {
  log "Rendering index.adoc -> index.html"
  asciidoctor --failure-level=WARN \
    -a relfileprefix="${OUT_DIR_NAME}/" \
    -o index.html index.adoc
}

# Renders all sources, one asciidoctor call per source folder so each folder
# gets the correct relative link back to the root index.html.
render_sources() {
  local sources dirs dir files home count=0
  sources="$(list_sources)"
  if [[ -z "$sources" ]]; then
    log "No other .adoc files found."
    return 0
  fi

  dirs="$(printf '%s\n' "$sources" | xargs -n1 dirname | sort -u)"
  while IFS= read -r dir; do
    home="$(home_link_for_dir "$dir")"
    files=()
    while IFS= read -r f; do
      [[ "$(dirname "$f")" == "$dir" ]] && files+=("$f")
    done <<< "$sources"
    log "Rendering ${#files[@]} file(s) in '$dir' (home: $home)"
    asciidoctor --failure-level=WARN \
      -a home="$home" \
      -R . -D "${OUT_DIR_NAME}" \
      "${files[@]}"
    count=$((count + ${#files[@]}))
  done <<< "$dirs"
  log "Rendered $count file(s) into ${OUT_DIR_NAME}/"
}

main() {
  if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then usage; exit 0; fi

  check_prerequisites
  local root
  root="$(resolve_root "${1:-}")"
  cd "$root"
  log "Docs root: $root"

  clean_output "$root"
  render_index || fail "Rendering index.adoc failed (warnings are treated as errors)."
  render_sources || fail "Rendering failed (warnings are treated as errors)."

  log "Checking links..."
  "$SCRIPT_DIR/check-links.sh" "$root" || fail "Broken links found."

  log "Done. Open $root/index.html"
}

main "$@"
