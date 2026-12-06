# Sourced by the demo recipe. Disposable HOME, synthetic Claude Code history, no real data.
# physical path on purpose: ai-sessions matches history by the resolved folder path
export HOME=/private/tmp/bin-demo; rm -rf "$HOME"; mkdir -p "$HOME"
mkdir -p "$HOME/Projects/old-name" "$HOME/shim"
printf '# old-name\n' > "$HOME/Projects/old-name/README.md"
# a fixture must not depend on whatever agents run on the recording machine
printf '#!/bin/sh\nexit 1\n' > "$HOME/shim/pgrep"; chmod +x "$HOME/shim/pgrep"
enc=$(printf '%s' "$HOME/Projects/old-name" | sed 's/[^A-Za-z0-9]/-/g')
mkdir -p "$HOME/.claude/projects/$enc"
printf '%s\n' \
  "{\"type\":\"user\",\"cwd\":\"$HOME/Projects/old-name\",\"message\":{\"role\":\"user\",\"content\":\"add a --dry-run flag\"}}" \
  "{\"type\":\"assistant\",\"cwd\":\"$HOME/Projects/old-name\",\"message\":{\"role\":\"assistant\",\"content\":[{\"type\":\"text\",\"text\":\"Done.\"}]}}" \
  > "$HOME/.claude/projects/$enc/session-1.jsonl"
export PATH="$HOME/shim:$PATH"
cd "$HOME"
