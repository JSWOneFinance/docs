---
name: update-document
description: Regenerate the HTML version of the AsciiDoc standards and templates — the top-level index.html plus every page under generated/. Use after any .adoc file is added, edited, renamed or deleted, or when the user asks to rebuild, refresh, regenerate or update the docs HTML.
---

# Update Document

Rebuilds HTML from the AsciiDoc sources in this repository.

## Output layout

```
index.adoc                → index.html                (links point into generated/)
standard/<name>.adoc      → generated/standard/<name>.html
template/<name>.adoc      → generated/template/<name>.html
<any-folder>/<name>.adoc  → generated/<any-folder>/<name>.html
```

`generated/` is deleted and rebuilt on every run, so pages for removed `.adoc` files disappear too. Never edit files in `generated/` or `index.html` by hand.

## Files in this skill

| File | Purpose |
|------|---------|
| `scripts/build-docs.sh` | Cleans `generated/`, renders `index.adoc` and all other `.adoc` files, then runs the link check. Warnings fail the build. |
| `scripts/check-links.sh` | Checks every local link and `#anchor` in `index.html` and `generated/`. Can be run on its own. |
| `assets/new-document-template.adoc` | Starting point for a new standard or template, with the required header. |

## Steps

1. **If a new `.adoc` document was added:**
   - Start it from `assets/new-document-template.adoc`. Its header must keep `:home: ../index.adoc` and the `link:{home}[Home]` line: the build overrides `home` so the Home link reaches the top-level `index.html` from inside `generated/`.
   - Link between documents with `xref:<relative-path>.adoc[Text]`, never with `.html` links.
   - Add the document to the matching table in `index.adoc` (and to its folder layout section).
2. **Run the build from the repository root:**
   ```bash
   .claude/skills/update-document/scripts/build-docs.sh .
   ```
3. **If it fails:**
   - *Render warning* (exit 1, message from asciidoctor): fix the reported line in the `.adoc` source. Common causes: a paragraph that is only `[placeholder]` (write `_[placeholder]_`), an unescaped `{name}` (write `\{name}`), or a duplicate section ID.
   - *Broken link* (exit 1, `BROKEN` lines): fix the `xref:` target or the anchor in the source, then rebuild.
   - *Setup problem* (exit 2): install asciidoctor (`brew install asciidoctor` or `gem install asciidoctor`), or run from the folder that contains `index.adoc`.
   - Re-run until it exits 0. Do not edit generated HTML to make the check pass.
4. **Report** to the user: how many pages were rendered, that the link check passed, and any source changes you made to fix warnings.

## Notes

- Requires `asciidoctor` (Ruby). No other dependencies; the scripts use bash, find, grep and sed only and work on macOS and Linux.
- Hidden folders (such as `.claude/`) and `node_modules/` are not rendered.
- Note and tip icons use Font Awesome from a CDN, so they show only when online; pages remain readable offline.
