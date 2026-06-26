if command --query lsd
    function ls --wraps "lsd" --description "List contents of directory"
        lsd --hyperlink auto $argv; 
    end
else
    function ls --wraps "ls" --description "List contents of directory"
        ls --color=auto $argv; 
    end
end

