# Market discovery and positioning memo — ifthenelse/bin

Date: 2026-12-06 · Target: `ifthenelse/bin` @ `main` (a toolbox of ~20 zsh/bash CLI scripts) · Language: English

Method: repository read-only inspection, `--help` output of each script, and 4 public web searches
(standard depth, 2026-12-06). Demand volumes were **not measured** (no Ahrefs/Product Hunt access);
everything below about demand is an observed signal or a hypothesis, never a market size.

## Product facts (verified from the scripts)

| Script | Verified behavior (source: `<script> --help`) |
| --- | --- |
| `ai-sessions` (+ `claude-mv`, `codex-mv`) | Moves a project folder and keeps Claude Code **and** Codex history attached; also `orphans` / `adopt` commands |
| `create-code-workspace` | Scaffolds a new project or audits an existing one for missing baseline files (docs, CI, hooks, AGENTS.md, restore-skills hook), asks, then commits them in one commit |
| `skills-migrate` | Lists skills used in a project's Claude Code / Codex chat history and prints `npx skills add` commands |
| `claude-handoff`, `claude-auto` | Start a new Claude session from the previous one; pick a Claude profile from the nearest `.claude-profile` |
| `git-prune-branches`, `concatenate`, `pdfunlock`, `create-favicons`, `create-social-share-images`, `create-youtube-short`, `ncdu-top-dirs`, `brew-cleanup-advisor`, `network-detect`, `zap-scan`, `spotlight-ignore-dev-folders`, `check-git-repos` | General macOS/dev utilities |

All scripts share one interface: `-h/--help`, `-v/--version` (`<name> <semver>`).
Not for the showcase (personal or git-ignored): `edge-bookmarks`, `secret-scan-all`, `save_ftlive00_data`, `export-gethired-files`.

## Observed demand signals

| Signal | Query / source | Date | Limitation |
| --- | --- | --- | --- |
| Several independent tools exist to move a Claude Code project and keep its history: [claudepath](https://pypi.org/project/claudepath/), [mvcp](https://github.com/plosson/mvcp), [ccmv](https://github.com/seflue/ccmv), [claude-repath](https://pypi.org/project/claude-repath/) | "tool to move project folder and keep Claude Code Codex session history attached" | 2026-12-06 | Existence of tools, not volume; maintenance not verified |
| Anthropic's tracker has reports that renaming the project root makes history inaccessible ([claude-code#33634](https://github.com/anthropics/claude-code/issues/33634)) | same | 2026-12-06 | One thread is not market size |
| Public dotfiles repos routinely keep a `bin/` of personal scripts ([haacked/dotfiles](https://github.com/haacked/dotfiles), [aefimov/bin](https://github.com/aefimov/bin)) | "personal ~/bin shell scripts collection..." | 2026-12-06 | Snippets only; popularity unknown |
| Project generators are a mature category: [Copier](https://copier.readthedocs.io/en/latest/comparisons/), Cookiecutter, Yeoman, Cruft | "project scaffolding CLI audit existing repo baseline files..." | 2026-12-06 | Search returned nothing on *auditing* an existing repo |
| `npx skills add` installs at project scope by default ([add-skills](https://github.com/webrix-ai/add-skills)); no tool found that derives the list from chat history | "migrate Claude Code skills to project level..." | 2026-12-06 | Absence in one search is not proof of absence |

## Alternatives

| Job | Direct alternative | Adjacent / manual | What `bin` does differently (verified) |
| --- | --- | --- | --- |
| Move a project, keep agent history | claudepath, mvcp, ccmv, claude-repath (Claude Code only, per their pages) | Manually renaming `~/.claude/projects/<encoded path>` | One tool for Claude Code **and** Codex; `orphans`/`adopt`. *Direct Codex-folder-move alternative: none found; unverified claim, do not state publicly as "only".* |
| Bootstrap / bring a repo up to baseline | Copier (template + update lifecycle), Cookiecutter, Cruft | GitHub template repos | Audit mode for an **existing** repo: lists missing baseline files, asks, adds only missing ones, never overwrites. *No direct audit-style alternative found; unverified.* |
| Project skills from history | none found | Copy skill folders by hand | Reads Claude Code + Codex history, prints install commands |
| Personal scripts collection | dotfiles repos | — | Uniform `--help`/`--version`, semver per script, tested flags |

## Positioning (feeds `.agents/product-marketing.md`)

- **Audience:** developers who use Claude Code and/or Codex on macOS and want small, dependable CLI glue around agent workflows.
- **Promise:** "Small, scriptable tools that keep your agent history, skills and project baseline in order."
- **Demonstrable result:** `ai-sessions mv old new` followed by an agent resuming the old conversation in the new folder; `create-code-workspace` audit listing missing files.
- **Search / answer intents (hypotheses):** "rename Claude Code project folder keep history", "move Codex sessions to new folder", "audit repo for missing AGENTS.md CI docs", "install Claude Code skills project level".
- **Claims allowed in public copy:** only those in the "Product facts" table. Unverified comparative claims ("only", "first") stay out.

## Evidence gaps

Demand volumes, star/traffic baselines and Product Hunt/Reddit fit are unmeasured. Competitor maintenance status was not checked. Re-run with Ahrefs or Product Hunt access to size the intents.
