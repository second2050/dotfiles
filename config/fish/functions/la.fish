if command --query lsd
    function la --wraps lsd --description "List contents of directory, including hidden files in directory using long format"
        lsd --long --all --git --human-readable --group-dirs first --hyperlink auto $argv;
    end
else
    function la --wraps ls --description "List contents of directory, including hidden files in directory using long format"
        ls -lah --color=auto $argv;
    end
end
