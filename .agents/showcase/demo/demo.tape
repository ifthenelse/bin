# Record: vhs .agents/showcase/demo/demo.tape
# Edit the steps below and re-run vhs after the tool changes.

Output demo.gif
Require ai-sessions

Set Shell "bash"
Set FontSize 20
Set Width 1200
Set Height 520
Set Padding 20
Set Framerate 24
Set TypingSpeed 50ms

Hide
Type 'export HOME="$(mktemp -d)"'
Enter
Type "clear"
Enter
Sleep 200ms
Show

# Recipe: run from the repository root:  vhs .agents/showcase/demo/demo.tape
# Real task: rename a project folder; its Claude Code history follows.
Hide
Type 'export PATH="$PWD:$PATH"; source ./.agents/showcase/demo/setup-fixture.sh'
Enter
Wait
Type "clear"
Enter
Sleep 200ms
Show

Type "ls ~/.claude/projects"
Sleep 400ms
Enter
Wait
Sleep 2s

Sleep 1s
Type "ai-sessions mv -y ~/Projects/old-name ~/Projects/new-name"
Sleep 400ms
Enter
Wait
Sleep 2s

Sleep 1s
Type "ls ~/.claude/projects"
Sleep 400ms
Enter
Wait
Sleep 2s

Type `grep -ho '"cwd":"[^"]*"' ~/.claude/projects/*/*.jsonl`
Sleep 400ms
Enter
Wait
Sleep 2s

Sleep 3s

Sleep 3s
