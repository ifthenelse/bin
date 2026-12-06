<p align="center"><img src="docs/assets/logo.svg" alt="bin" width="96" height="96"></p>

# bin

A toolbox of small command-line scripts for macOS developers who work with Claude Code and Codex. Rename a project folder without losing its agent history, bring a repository up to a baseline, and turn the skills you used into project-level installs.

Every script has `-h/--help` and `-v/--version`, and is versioned on its own with [SemVer](https://semver.org/).

<p align="center"><img src="docs/assets/demo.gif" alt="Terminal recording: ai-sessions mv renames a project folder; the Claude Code history folder and the cwd entries in it change from old-name to new-name." width="800"></p>

*`ai-sessions mv` renames `old-name` to `new-name` and the Claude Code history follows (recorded on a disposable fixture, Claude Code history only).*

## What's inside

| Script | What it does |
| --- | --- |
| [`ai-sessions`](ai-sessions) (+ [`claude-mv`](claude-mv), [`codex-mv`](codex-mv)) | Moves or renames a project folder and keeps its Claude Code and Codex history attached; lists and adopts orphaned sessions |
| [`create-code-workspace`](create-code-workspace) | Scaffolds a new project, or audits an existing one for missing baseline files (docs, CI, hooks, `AGENTS.md`) and commits only those |
| [`skills-migrate`](skills-migrate) | Lists the skills used in a project's Claude Code and Codex chats and prints the `npx skills add` commands that install them at project level |
| [`claude-handoff`](claude-handoff), [`claude-auto`](claude-auto) | Start a new Claude session from the previous one; pick a Claude profile from the nearest `.claude-profile` file |

Also in the box: [`git-prune-branches`](git-prune-branches), [`concatenate`](concatenate), [`pdfunlock`](pdfunlock), [`create-favicons`](create-favicons), [`create-social-share-images`](create-social-share-images), [`create-youtube-short`](create-youtube-short), [`ncdu-top-dirs`](ncdu-top-dirs), [`brew-cleanup-advisor`](brew-cleanup-advisor), [`network-detect`](network-detect), [`zap-scan`](zap-scan), [`spotlight-ignore-dev-folders`](spotlight-ignore-dev-folders) and [`check-git-repos`](check-git-repos). Run any of them with `--help`.

## Installation

Clone the repository and put it on your `PATH`:

```sh
git clone https://github.com/ifthenelse/bin.git ~/bin
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc && exec zsh
```

Check it:

```sh
ai-sessions --version
```

Requirements: macOS with `zsh` and `bash`. Some scripts need extra tools, and each one tells you when something is missing: `perl` for `ai-sessions`, `jq` for `skills-migrate`, `python3` 3.11 or later for the agent-hook step of `create-code-workspace` (skipped with a warning otherwise), `qpdf` for `pdfunlock`, ImageMagick for `create-favicons`.

## Quickstart

Preview moving a project folder and its Claude Code and Codex history, then do it:

```sh
ai-sessions mv --dry-run ~/Projects/old-name ~/Projects/new-name
ai-sessions mv ~/Projects/old-name ~/Projects/new-name
```

If you already moved the folder yourself, repair only the history:

```sh
ai-sessions mv --no-move ~/Projects/old-name ~/Projects/new-name
```

Check what a repository is missing, without changing anything (exit code 1 if something is missing):

```sh
cd ~/Projects/my-app
create-code-workspace --check
```

List the skills your chats used in this folder and get the install commands:

```sh
cd ~/Projects/my-app
skills-migrate
```

## Conventions

- `-h/--help` prints usage to stdout; `-v/--version` prints `<name> <version>`.
- `create-code-workspace` asks before it changes an existing project.
- Personal or private settings live outside the repository (for example in `~/.config`).

## Security

Report vulnerabilities privately; see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE)
