# Switch between fish's built-in prompt styles. The choice is saved
# (universal variable), so new shells use it too.
#   prompt                 list styles, current one marked with *
#   prompt NAME            switch to NAME
#   prompt NAME --session  switch only this shell, don't save
#   prompt --apply         load the saved style (config.fish calls this)
function prompt --description 'Switch fish prompt style'
    set -l default default
    set -l builtin (fish_config prompt list)

    if test "$argv[1]" = --apply
        set -l name $default
        set -q fish_prompt_style; and contains -- $fish_prompt_style $builtin; and set name $fish_prompt_style
        fish_config prompt choose $name
        return
    end

    if not set -q argv[1]
        set -l current $default
        set -q fish_prompt_style; and set current $fish_prompt_style
        for p in $builtin
            test $p = $current; and echo "* $p"; or echo "  $p"
        end
        echo "preview all: fish_config prompt show"
        return
    end

    if not contains -- $argv[1] $builtin
        echo "prompt: no such style '$argv[1]' (run 'prompt' to list)" >&2
        return 1
    end
    fish_config prompt choose $argv[1]
    contains -- --session $argv; or set -U fish_prompt_style $argv[1]
end
