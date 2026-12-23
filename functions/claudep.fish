# Force the personal (Max) account regardless of directory, e.g. when the
# company plan runs out of usage.
function claudep
    python3 $HOME/.claude/scripts/mcp-inherit-worktree.py
    command claude $argv
end
