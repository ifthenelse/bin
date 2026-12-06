# OSS Showcase handoff — ifthenelse/bin

Target: `main` @ `136b6ce` · Scope: whole toolbox · License: MIT (chosen) · Language: English
Execution: step-by-step (user chose "Accept once" for step 1). External writes need separate approval.

## Service preflight (2026-12-06)

| Service | Status | Note |
| --- | --- | --- |
| GitHub MCP | unauthorized | needs `/mcp`; fallback below |
| `gh` CLI as `ifthenelse` | ready (read-only verified) | write scope not tested; no mutation attempted |
| Ahrefs / Product Hunt | unavailable | demand volumes left unmeasured |

## Plan

| # | Step | Status | Next action / blocker |
| --- | --- | --- | --- |
| 1 | Market discovery and competitor research | Done | `.agents/showcase/research.md`, `.agents/product-marketing.md` |
| 2 | Branding and art direction | Done | `.agents/brand-guidelines.md`; mark A + palette approved; assets in `docs/assets/` |
| 3 | README (new draft) + LICENSE (MIT, draft) | Done | `README.md`, `LICENSE`, `.agents/product-facts.json`; install verified from a clean clone of the public repo (pre-push state); README example output omitted until the demo |
| 4 | Demo (fixture-based recording) | Done | `docs/assets/demo.gif` (25 s, ~80 KB) embedded in README; recipe in `.agents/showcase/demo/` (re-record: `vhs .agents/showcase/demo/demo.tape` from the repo root); `ttyd` installed with approval; capture inspected, only fixture paths visible |
| 5 | Project page under `docs/` | Done | `docs/index.html`; live at https://ifthenelse.github.io/bin/ (Pages: main, `/docs`; `HANDOFF.md` excluded via `docs/_config.yml`) |
| 6 | SEO / GEO / AEO, repo About and topics | Done | FAQ, `docs/llms.txt`, sitemap, robots; About text and 8 topics applied. No `og:image` yet; keyword demand unmeasured |
| 7 | Quality checks | Done | Links, anchors, alt text, JSON-LD, private-data scan, claims checked against scripts. Not run: light-mode/desktop visual check, Lighthouse |
| 8 | Launch strategy and calendar | Skipped | Maintainer decision 2026-12-06: no launch plan for this repo |
| 9 | Product Hunt / X / Reddit drafts | Skipped | Maintainer decision 2026-12-06: no launch for this repo |

Publishing, commits, pushes, Pages and settings changes are separate external writes.
