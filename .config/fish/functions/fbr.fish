function fbr --description 'fzf-pick a git branch and switch to it'
    set -l branch (git branch --all --sort=-committerdate --format='%(refname:short)' | string match -v '*HEAD*' | fzf --prompt="branch: ")
    test -n "$branch"; or return
    git switch (string replace -r '^origin/' '' $branch)
end
