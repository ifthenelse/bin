# Agent notes

## Skills

Use skills whenever one fits the task, from **both** places:

- **Project skills**: `.claude/skills/` and `.agents/skills/` in this repo (skills.sh layout).
- **Globally installed skills**: `~/.claude/skills`, `~/.agents/skills`, and skills provided by
  installed plugins. Check the available-skills list before starting and invoke matching global
  skills (e.g. code review, tech debt, Cloudflare/wrangler, security review) instead of improvising.
- Project skills win over global ones on a name clash.
- Install from skills.sh: `npx skills add <owner/repo>` (add `-g` to install globally); browse with
  `npx skills find`.
- `.agents/skills/advtimer/SKILL.md` is this project's own skill (a skill is a folder with a
  `SKILL.md`; a root `SKILLS.md` is only a template and is ignored).

## DOs

- Bump script versions based on the changes
- When adding, renaming or removing a script, update in the same change: the `README.md` "What's inside"
  table, the script table, FAQ and `llms.txt` in `docs/` (the public GitHub Pages site), and the
  repository About text and topics if the scope changes. Keep every claim verifiable against the script
  (`--help` output, flags, requirements).

## DON'Ts

- Never perform destructive actions unless confirmed by the user

## Security rules

- Never interpolate user data (timer names, webhook URLs, shared presets) into `innerHTML` or inline
  `on*=` handlers; use `textContent`, `data-*` attributes and delegated listeners.
- Secrets live in env / GitHub environment secrets only, never in the repo.
- Never commit `.specstory/` (AI chat history); it is git-ignored.
- Releases run only through `.github/workflows/release.yml`; deploys go through `wrangler`.

## Conventions

- Conventional Commits v1.0.0 (see https://www.conventionalcommits.org/en/v1.0.0/); header max 72 chars.
- Semantic Versioning v2.0.0 (see https://semver.org/) for executables and scripts.
- Node version is pinned in `.node-version`; run `npx tsc --noEmit` and `npm test` before pushing.

## CI pipeline efficiency (assess first, then optimize)
Goal: fast PR feedback, minimal wasted runner minutes, no loss of safety. Applies to any project type. Ask the user before changing workflows, unless they asked for CI optimization.

### 1. Assess (read-only, before editing anything)
- **Project type** from manifests: `Cargo.toml` (Rust), `package.json` + lockfile (Node), `pyproject.toml`/`uv.lock` (Python), `go.mod`, `pom.xml`/`build.gradle` (JVM), `*.csproj` (.NET), `Package.swift`/`*.xcodeproj` (Apple), `Dockerfile` (image build), docs/static site, monorepo workspaces. Note: build/test commands, dependency cache location, whether multi-OS/version support is a real promise, and release/deploy steps.
- **Inventory**: `.github/workflows/*` triggers (`push`, `pull_request`, `schedule`, `workflow_dispatch`), matrices, runner types, repo visibility (public = free minutes; private = macOS x10, Windows x2 multipliers).
- **Measure**: `gh run list -L 100 --json workflowName,event,createdAt,updatedAt --jq 'group_by(.workflowName+"|"+.event)|.[]|[.[0].workflowName,.[0].event,length,((map((.updatedAt|fromdate)-(.createdAt|fromdate))|add)/length|floor)]|@tsv'` gives runs and average seconds per workflow and event. Use `gh run view <id> --json jobs` for per-job timing.
- **Look for waste**: same checks on `pull_request` and `push` to the default branch; no `concurrency`; no dependency cache; the same build repeated in several jobs; full-history scans on every PR; full OS matrix on every push; heavy jobs on docs-only changes; missing `timeout-minutes`.

### 2. Rules
- **PR vs push to default branch**: the PR run is the gate. With squash merge, the push run tests a *new* commit (different SHA), so it is only a post-merge safety net against semantic conflicts. Drop the duplicate gate only if the safeguard exists: merge queue (`merge_group` trigger) or required status checks with "require branches to be up to date". Otherwise keep a slim push run (one OS, fast tests, baseline scans) and keep release/deploy/baseline-analysis jobs there. Never remove it without the safeguard.
- **Concurrency**: `concurrency: { group: ${{ github.workflow }}-${{ github.ref }}, cancel-in-progress: ${{ github.event_name == 'pull_request' }} }`. Never cancel runs on the default branch, release or deploy.
- **Cache** dependencies keyed on the lockfile (`setup-*` cache inputs, `Swatinem/rust-cache`, uv cache, Docker buildx cache). Do not cache build output across toolchain versions blindly.
- **Build once**: share artifacts between jobs with `upload-artifact`/`download-artifact` instead of rebuilding.
- **Fail fast order**: format/lint/typecheck first (`needs`), then tests, then the expensive matrix.
- **Matrix**: full OS/version matrix on PR only for platforms the project promises; extra platforms on `schedule` or release. Use expensive runners (macOS, Windows, arm) only where platform-specific code exists.
- **Path filters**: skip heavy jobs for docs-only changes with a `changes` job (e.g. `dorny/paths-filter`) and job-level `if`, not workflow-level `paths` (that leaves required checks pending forever). Expose one aggregate job (`ci-ok`, `if: always()`, `needs: [...]`) as the single required check.
- **Scans**: PR runs scan only the diff or commit range; full-history secret scans, deep SAST and dependency audits run on `schedule` and on the default branch.
- **Hygiene**: `timeout-minutes` on every job, least-privilege `permissions`, actions pinned to commit SHAs.
- **After changes**: update the ruleset's required status checks if job names or matrix entries changed (a job skipped by `if` counts as passed), then re-measure and report before/after run time and minutes per merged PR.
<!-- hardening:ci:end -->
