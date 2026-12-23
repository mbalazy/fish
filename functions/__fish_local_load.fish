# Loads the local config once per shell: conf.d/zz-local.fish at startup, and
# the functions that depend on it on first use, so a shell started before the
# local directory existed picks it up without a restart.
function __fish_local_load
    set -q __fish_local_loaded; and return
    set -g __fish_local_loaded 1
    set -q FISH_LOCAL_DIR; or set -g FISH_LOCAL_DIR $HOME/.claude/fish-local
    test -d $FISH_LOCAL_DIR; or return
    if test -d $FISH_LOCAL_DIR/functions; and not contains -- $FISH_LOCAL_DIR/functions $fish_function_path
        set -p fish_function_path $FISH_LOCAL_DIR/functions
    end
    for f in $FISH_LOCAL_DIR/conf.d/*.fish
        source $f
    end
end
