# desc: Claude Code CLI (claude) + 2 account profiles (claude1, claude2) sharing claude/settings.json
# default: on
# check: { [ -x ~/.local/bin/claude ] || has claude; } && [ "$(readlink ~/.claude/settings.json)" = "$DOTFILES/claude/settings.json" ] && [ "$(readlink ~/.claude-acc2/settings.json)" = "$DOTFILES/claude/settings.json" ]
if [ -x ~/.local/bin/claude ] || has claude; then
    ok "claude already installed ($(~/.local/bin/claude --version 2> /dev/null || claude --version))"
else
    curl -fsSL https://claude.ai/install.sh | bash
    ok "claude installed"
fi

# Profile 1: ~/.claude (default). Profile 2: ~/.claude-acc2 (CLAUDE_CONFIG_DIR, see .zshrc aliases)
for dir in ~/.claude ~/.claude-acc2; do
    link claude/settings.json "$dir/settings.json"
done

# Profile 2 uses the same skills as profile 1
if [ ! -e ~/.claude-acc2/skills ]; then
    mkdir -p ~/.claude/skills
    ln -s ~/.claude/skills ~/.claude-acc2/skills
    ok "linked ~/.claude-acc2/skills -> ~/.claude/skills"
fi

ok "sign in: run 'claude1' then /login (account 1), 'claude2' then /login (account 2)"
