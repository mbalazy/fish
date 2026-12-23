# Claude Code: the account is picked by directory. `claude_profiles`, set in the
# local config (conf.d/zz-local.fish), holds "DIR=FUNCTION" pairs: the first DIR
# that prefixes $PWD names the function that launches claude there. Everywhere
# else the personal account runs. See also claudep / claudec.
function claude
    __fish_local_load
    for rule in $claude_profiles
        set -l kv (string split -m1 = -- $rule)
        if string match -q -- "$kv[1]*" $PWD
            $kv[2] $argv
            return
        end
    end
    claudep $argv
end
