# CLAUDE.md

Guidance for Claude Code when working in this repository.

## What this repo is

`JSWOneFinance/docs` — the home of JSW One Finance engineering documentation
(process standards: work items, ticket workflow, sprints, releases).

Current state: only a static placeholder page (`index.html`, "Coming Soon")
is published. An AsciiDoc version (`index.adoc` using `include::partials/...`
and `xref:standards/...`, Antora-style) was tried in commit `6a30988` and
reverted in `8f504e7`. Read `git show 6a30988` before re-introducing AsciiDoc
so the structure stays consistent.

## Layout

```
index.html   Static placeholder page (inline CSS, no build step, no JS)
.gitignore   Generated toptal template + repo-specific ignores
```

No build tooling, package manager or tests exist yet. Don't invent commands —
if you add a toolchain (e.g. Antora, Asciidoctor), document its build/preview
commands here in the same change.

## Preview

Open the page directly, or serve it locally:

```bash
python3 -m http.server 8000
```

## Conventions

- **HTML/CSS**: keep `index.html` self-contained (inline `<style>`), mobile-first,
  semantic elements (`main`, `footer`), accessible labels on form fields.
- **AsciiDoc (when added)**: one sentence per line; shared attributes via
  `partials/attributes.adoc` (`{company}`, `{docs-version}`, `{docs-owner}`);
  cross-link with `xref:`, never raw relative HTML links.
- **Writing style**: plain, direct English; short sentences; "must" for rules,
  "should" for recommendations.
- **No secrets or personal data** in docs — use placeholders, never real
  customer, employee or credential values.

## Known gaps

- `index.html` footer still says "Your Brand Name".
- The notify form posts to `action="#"`; there is no backend. Don't wire it to
  any external service without explicit approval.

## Git

- Default branch: `main`. Work on a feature branch and open a PR.
- Commit format: `<type>: <description>` (feat, fix, docs, refactor, chore, ci).
- Never commit `.claude/settings.local.json` or `CLAUDE.local.md` (gitignored).
