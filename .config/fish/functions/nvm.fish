# nvm is a bash function. This runs it in bash, so `nvm install` / `nvm ls`
# work. `nvm use` can't change fish's PATH from a child bash, so this
# function does that part itself.
function nvm --description 'Node Version Manager (via bash)'
    bash -c 'source "$NVM_DIR/nvm.sh" && nvm "$@"' nvm $argv
    or return

    if contains -- "$argv[1]" use install
        # Re-resolve the requested version and put it first on PATH.
        set -l bin (bash -c 'source "$NVM_DIR/nvm.sh" && nvm which "$@"' nvm $argv[2] 2>/dev/null)
        test -n "$bin"; or return
        set -l node_bin (path dirname $bin)
        # drop any other nvm node dirs, then prepend the chosen one
        set -gx PATH (string match -v "$NVM_DIR/versions/node/*" $PATH)
        set -gx PATH $node_bin $PATH
    end
end
