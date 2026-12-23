# Everything else lives in conf.d/ (loaded alphabetically before this file)
# and functions/ (autoloaded). Key bindings mode is universal:
#   set -U fish_key_bindings fish_vi_key_bindings
set fish_greeting

# Ctrl-T: attach to tmux, or start it. Not inside Tern, which has its own
# sessions: there the key would nest a tmux in a Tern tab.
if not set -q TERN_PANE
    bind \ct 'commandline -r "tmux attach 2>/dev/null; or tmux"; commandline -f execute'
end
