# vim:et:ts=4:sw=4
#
#// SPDX-License-Identifier: Apache-2.0
if not test "$TERM" = "contour"
    return
end

# if contour is available on the host load shell integration directly
if command --query contour
    contour generate integration shell fish to - | source && return
end
echo "Warning: using built-in contour integration"

function __contour_native_marks --argument-names fish_version mark_prompt_status
    set -l parts (string match -ar '\d+' -- (string replace -r '[^0-9.].*$' '' -- $fish_version)) 0 0 0
    set -l number (math "$parts[1] * 10000 + $parts[2] * 100 + $parts[3]")
    test $number -ge 40000; or return
    if test "$mark_prompt_status" != 1
        printf '%s\n' A C D
        test $number -ge 40001; and echo cmdline
        test $number -ge 40300; and echo B
    end
    echo cwd
end

status test-feature mark-prompt
set -l __contour_mark_prompt_status $status
set -g __contour_native (__contour_native_marks $version $__contour_mark_prompt_status)

function __contour_prompt_end
    printf "\e]133;B\e\\"
end

function __contour_wrap_fish_prompt
    functions -q fish_prompt; or return
    functions fish_prompt | string match -q '*__contour_prompt_end*'; and return
    functions -e __contour_original_fish_prompt
    functions -c fish_prompt __contour_original_fish_prompt
    function fish_prompt
        __contour_original_fish_prompt
        __contour_prompt_end
    end
end

function precmd_hook_contour -d "Shell Integration hook to be invoked before each prompt" -e fish_prompt
    set -l exit_status $status
    if set -q _contour_command_running; and not contains -- D $__contour_native
        printf "\e]133;D;%s\e\\" $exit_status
    end
    set -e _contour_command_running
    printf '\e[?2028l'
    contains -- A $__contour_native; or printf "\e]133;A\e\\"
    contains -- cwd $__contour_native
    or printf "\e]7;file://%s%s\e\\" $hostname (string escape --style=url -- $PWD)
    contains -- B $__contour_native; or __contour_wrap_fish_prompt

end

function preexec_hook_contour -d "Run after printing prompt" -e fish_preexec
    printf "\e[?2028h"
    contains -- C $__contour_native
    or printf "\e]133;C;cmdline_url=%s\e\\" (string escape --style=url -- $argv[1])
    set -g _contour_command_running 1
end
