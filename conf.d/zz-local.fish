# Machine-, client- and account-specific config lives outside this repo, which
# is public: env vars, per-directory account rules, extra functions.
set -q FISH_LOCAL_DIR; or set -g FISH_LOCAL_DIR $HOME/.claude/fish-local
if test -d $FISH_LOCAL_DIR
    test -d $FISH_LOCAL_DIR/functions; and set -p fish_function_path $FISH_LOCAL_DIR/functions
    for f in $FISH_LOCAL_DIR/conf.d/*.fish
        source $f
    end
end
