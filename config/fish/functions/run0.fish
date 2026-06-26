if command --query run0
    function run0 --wraps=run0
        command run0 \
            --background='' \
            --shell-prompt-prefix='' \
            $argv
        printf '\e[1$~'
    end
end

