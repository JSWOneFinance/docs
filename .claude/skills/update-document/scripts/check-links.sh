#!/usr/bin/env bash
#
# check-links.sh — Verify local links in the generated HTML.
#
# Checks index.html and every file under generated/ for:
#   * links to local files that do not exist
#   * links to #anchors that do not exist in the target page
# External links (http, https, mailto, data, javascript) are skipped.
#
# Usage:
#   check-links.sh [DOCS_ROOT]
#
# Exit codes: 0 = all links valid, 1 = broken links found, 2 = setup problem.

set -euo pipefail

readonly OUT_DIR_NAME="generated"

root="${1:-$PWD}"
[[ -d "$root" ]] || { echo "ERROR: Docs root '$root' is not a directory." >&2; exit 2; }
cd "$root"
[[ -f index.html ]] || { echo "ERROR: index.html not found. Run build-docs.sh first." >&2; exit 2; }

broken=0
checked=0

# Prints one href per line for an HTML file.
extract_hrefs() {
  grep -o 'href="[^"]*"' "$1" | sed -e 's/^href="//' -e 's/"$//' || true
}

is_external() {
  case "$1" in
    http://*|https://*|mailto:*|data:*|javascript:*|//*) return 0 ;;
    *) return 1 ;;
  esac
}

anchor_exists() {
  local file="$1" anchor="$2"
  grep -q "id=\"${anchor}\"" "$file"
}

check_file() {
  local page="$1" dir href path anchor target
  dir="$(dirname "$page")"
  while IFS= read -r href; do
    [[ -z "$href" ]] && continue
    is_external "$href" && continue
    checked=$((checked + 1))

    path="${href%%#*}"
    anchor=""
    [[ "$href" == *"#"* ]] && anchor="${href#*#}"

    if [[ -z "$path" ]]; then
      target="$page"
    else
      target="$dir/$path"
    fi

    if [[ ! -f "$target" ]]; then
      echo "BROKEN  $page -> $href (file not found)"
      broken=$((broken + 1))
    elif [[ -n "$anchor" && "$target" == *.html ]] && ! anchor_exists "$target" "$anchor"; then
      echo "BROKEN  $page -> $href (anchor not found)"
      broken=$((broken + 1))
    fi
  done < <(extract_hrefs "$page")
}

pages=(index.html)
if [[ -d "$OUT_DIR_NAME" ]]; then
  while IFS= read -r p; do pages+=("$p"); done < <(find "$OUT_DIR_NAME" -type f -name '*.html' | sort)
fi

for page in "${pages[@]}"; do
  check_file "$page"
done

echo "Checked $checked local link(s) in ${#pages[@]} page(s); broken: $broken"
[[ "$broken" -eq 0 ]]
