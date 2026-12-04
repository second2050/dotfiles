# switch to zellij if connected via ssh and interactive
if status is-interactive && set -q SSH_CLIENT && command --query zellij && not set -q NO_ZELLIJ
    set --erase SSH_CLIENT
    set --erase SSH_TTY
    set --erase SSH_CONNECTION
    # if agent forwarding is in use, symlink the SSH_AGENT_SOCK on connection
    # to a known location which can be updated to a new socket on reconnection
    if set -q SSH_AUTH_SOCK
        ln -sf "$SSH_AUTH_SOCK" "$HOME/.ssh/agent.sock"
    end
    set --export SSH_AUTH_SOCK "$HOME/.ssh/agent.sock"
    # run zellij in a systemd user scope if possible
    if command --query systemd-run && not userctl is-active zellij-remote.scope --quiet
        exec systemd-run --scope --user --quiet \
            --setenv=SSH_AUTH_SOCK \
            --unit="zellij-remote" -- \
            zellij attach --create remote
    else if command --query systemd-run && userctl is-active zellij-remote.scope --quiet
        exec zellij attach remote
    else # fallback for non systemd systems
        exec zellij attach --create remote
    end
end

# Keybindings
## Cursor Movement
bind ctrl-left backward-word
bind ctrl-right forward-word
bind alt-left prevd-or-backward-token
bind alt-right nextd-or-forward-token
## Token Deletion
bind ctrl-delete kill-word
bind ctrl-backspace backward-kill-word
bind alt-delete kill-token
bind alt-backspace backward-kill-token
## Others
bind shift-enter insert-line-under # shift-enter
bind alt-c "fish_commandline_prepend command"
bind alt-i __sekii_show_git_status
bind ctrl-m "mommy --toggle &> /dev/null && commandline -f repaint"
if command --query run0 # use run0 if it is available
    bind alt-s "fish_commandline_prepend run0"
end

set SHELL_GAMBLE "$XDG_CONFIG_HOME/fish/shell-gamble.fish"
if test -e $SHELL_GAMBLE; source $SHELL_GAMBLE; end
