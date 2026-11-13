if not test "$TERM" = "contour"
    return
end

function precmd_hook_karui -d "Shell Integration hook to be invoked before each prompt" -e fish_prompt
    # Set tab name to something memorable
    printf "\e]30;%s %s-%s\e\\" \
        "$(if test $SHLVL -gt "1"
            printf "%s " "$SHLVL"
        else 
            printf ""
        end)" \
        "$__karui_adjective" \
        (string split " " "$__karui_pokemon")[1]
end

function preexec_hook_karui -d "Run before executing command" -e fish_preexec
    set -f __app (string split " " $argv[1] | string match --regex --invert "=" -m 2)
    if test "$__app[1]" = "fg" # correct the command if using fg
        if test "$__app[2]" != ""
            set __app (jobs --command (__fish_expand_pid_args "$__app[2]"))
        else
            set __app (jobs --command --last)
        end
    end
    switch $__app[1]
        case '.'; set -f __icon "󱄅"; set -f __app $__app[2]
        case cat bat less; set -f __icon "󰧮"
        case fish_config nixos_config; set -f __icon ""
        case git; set -f __icon ""
        case journalctl; set -f __icon ""
        case nix nh nom lix ','; set -f __icon "󱄅"
        case nvim vim vi; set -f __icon ""
        case run0; set -f __icon ""; set -f __app (if test "$__app[2]" = ""; printf 'run0'; else; printf $__app[2]; end)
        case systemctl 'systemd*' userctl; set -f __icon "󰣖"
        case '*'; set -f __icon ""
    end
    printf "\e]30;%s %s\e\\" "$__icon" "$__app[1]" #"$__karui_adjective" "$__karui_pokemon"
end
