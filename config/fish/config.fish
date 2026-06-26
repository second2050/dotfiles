# switch to zellij if connected via ssh and interactive
if status is-interactive && set -q SSH_CLIENT && command --query zellij
    set --erase SSH_CLIENT
    set --erase SSH_TTY
    set --erase SSH_CONNECTION
    # if agent forwarding is in use, symlink the SSH_AGENT_SOCK on connection
    # to a known location which can be updated to a new socket on reconnection
    if set -q SSH_AUTH_SOCK
        ln -sf "$SSH_AUTH_SOCK" "$HOME/.ssh/agent.sock"
        set SSH_AUTH_SOCK "$HOME/.ssh/agent.sock"
    end
    # run zellij in a systemd user scope if possible
    if command --query systemd-run
        exec systemd-run --scope --user zellij attach --create remote
    else
        exec zellij attach --create remote
    end
end

# Keybindings (Konsole/Yakuake)
bind \eOM insert-line-under # shift-enter
bind alt-c "fish_commandline_prepend command"
bind alt-i __sekii_show_git_status
bind ctrl-delete kill-word
bind ctrl-h backward-kill-word
bind ctrl-m "mommy --toggle &> /dev/null && commandline -f repaint"
if command --query run0 # use run0 if it is available
    bind alt-s "fish_commandline_prepend run0"
end

