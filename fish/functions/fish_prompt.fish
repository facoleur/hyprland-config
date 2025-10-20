function git_custom_status
    set branch (git symbolic-ref --short HEAD ^/dev/null 2>/dev/null)
    if test -n "$branch"
        set dirty (git status --porcelain 2>/dev/null)
        if test -n "$dirty"
            echo -n "$branch ✗"
        else
            echo -n "$branch ✓"
        end
    end
end

function fish_prompt
    set git_status (git_custom_status)
    set cwd (prompt_pwd)

    # Colors
    set_color normal
    echo -n -s (set_color --bold) $git_status " " (set_color --bold yellow) "[" $cwd "] " (set_color normal)
end

