# Brand guidelines — bin

## Approved palette

Approved by the maintainer on 2026-12-06. Contrast ratios computed with the WCAG 2.x formula.

| Role | Hex | Used on | Contrast |
| --- | --- | --- | --- |
| Ink — text, dark canvas | `#0F172A` | paper `#F8FAFC` | 17.1:1 |
| Paper — light canvas | `#F8FAFC` | — | — |
| Accent (light mode) — links, focus ring | `#0F766E` | paper `#F8FAFC` | 5.2:1 (AA text) |
| Accent (dark mode) — links, focus ring, mark glyph | `#5EEAD4` | ink `#0F172A` | 12.1:1 |
| Muted text | `#475569` | paper `#F8FAFC` | 7.2:1 |

Focus: 2 px outline in the accent for the active scheme, offset 2 px. Never rely on colour alone for state.

## Art direction and voice

- **Focal point:** one real terminal result (the fixture demo of `ai-sessions mv`, then `create-code-workspace` audit output). The quickstart stays above the fold.
- **Typography:** system sans-serif stack for prose; monospace stack (`ui-monospace, SFMono-Regular, Menlo, monospace`) for commands, script names and the wordmark. No web fonts.
- **Voice:** plain, concrete, terminal-first, second person, present tense. Name the task, show the command. No superlatives; no "only", "first" or "best" without evidence (see `.agents/showcase/research.md`).
- **Words for the product:** "a toolbox of small CLI scripts", "keeps your agent history attached", "audit", "baseline". Avoid: "powerful", "seamless", "AI-powered".

## Mark and approved exports

Chosen mark: **A · Prompt** — a shell chevron and cursor on a rounded ink tile. Stroke-based master (strokes not expanded; fine for web and README use).

| File | Use |
| --- | --- |
| `docs/assets/logo.svg` | README header, Pages header, social preview source |
| `docs/assets/logo-glyph-mono.svg` | one-colour use on light backgrounds (no tile); invert with CSS for dark |
| `docs/assets/favicon.svg`, `docs/assets/favicon.ico` (16/32/48) | browser tab |

Minimum size: 16 px (tile + glyph checked at 16 and 32 px; glyph-only mono checked at 16 and 32 px). Clear space: half the chevron height. Not exported (not consumed yet): app icons, PWA icons, social image (made at the page stage).

## Decisions and provenance

- 2026-12-06: scope = whole toolbox; mark A and the palette approved by the maintainer after viewing three concepts (A Prompt, B Tilde-slash, C Tray). Concept sheets stay outside the repo (scratch).
- Supporting skill: logo-design (concept sheet, SVG audit 98/100, render checks). Marks drawn originally in this run; no third-party assets, so no licence constraints beyond the repo's MIT licence (pending).
- Deferred: registering `logo`/`favicon` in `.agents/product-facts.json` (file is created at the README step); social preview; dark-mode variant of the mono glyph.
