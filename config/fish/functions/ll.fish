if command --query lsd
    function ll --wraps "lsd" --description "List contents of directory using long format"
        lsd --long --git --human-readable --group-dirs first --hyperlink auto $argv;
    end
else
    function ll --wraps "ls" --description "List contents of directory using long format"
        lsd -lh --color=auto $argv;
    end
end

