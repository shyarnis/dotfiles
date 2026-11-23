function fcd --description 'fzf-pick a directory under the current one and cd'
    set -l dir (find . -type d \( -name .git -o -name node_modules -o -name target -o -name .venv \) -prune -o -type d -print 2>/dev/null | fzf --prompt="cd: ")
    test -n "$dir"; and cd $dir
end
