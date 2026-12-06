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
