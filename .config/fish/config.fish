# ~/.config/fish/config.fish
# Ported from ~/.zshrc. Functions live in ./functions (autoloaded on first use).
#
#   reload:     exec fish
#   abbrs:      abbr --show
#   web config: fish_config

# ─── Environment ─────────────────────────────────────────────────────
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx MANPAGER "nvim +Man!"
set -gx LANG en_US.UTF-8

# go
set -gx GOPATH $HOME/go

# pnpm
set -gx PNPM_HOME $HOME/.local/share/pnpm

# nvm (nvm itself is bash-only; see functions/nvm.fish)
set -gx NVM_DIR $HOME/.nvm

# ─── PATH ────────────────────────────────────────────────────────────
# fish_add_path skips dirs that are already present or don't exist.
# Listed lowest priority first; each one is prepended.
fish_add_path -g /usr/local/go/bin $GOPATH/bin
fish_add_path -g $HOME/.cargo/bin
fish_add_path -g $HOME/flutter/bin
fish_add_path -g $PNPM_HOME/bin
fish_add_path -g $HOME/.local/bin/zig-compiler
fish_add_path -g $HOME/.opencode/bin
fish_add_path -g $HOME/bin $HOME/.local/bin

# Node from nvm's default alias, so node/npm work without running `nvm use`.
if test -d $NVM_DIR/versions/node
    set -l want (string replace -r '^v' '' (cat $NVM_DIR/alias/default 2>/dev/null))
    set -l node_dir (path filter -d $NVM_DIR/versions/node/v$want*)
    # alias is "node", "lts/*" or missing: fall back to newest installed
    test -z "$node_dir"; and set node_dir (path sort $NVM_DIR/versions/node/v*)
    test -n "$node_dir"; and fish_add_path -g $node_dir[-1]/bin
end

# Everything below only matters for a shell you type into.
status is-interactive; or return

# ─── Shell behaviour ─────────────────────────────────────────────────
# No "Welcome to fish" banner.
set -g fish_greeting

# Vi mode, like oh-my-zsh's vi-mode plugin.
# Autosuggestions and syntax highlighting are built into fish.
set -g fish_key_bindings fish_vi_key_bindings
set -g fish_cursor_default block
set -g fish_cursor_insert line
set -g fish_cursor_replace_one underscore
set -g fish_cursor_visual block

# ─── Appearance ──────────────────────────────────────────────────────
# Stock fish prompt and colours. Try others with `prompt NAME`
# (run `prompt` to list) or `fish_config` for colour themes.
prompt --apply

function fish_user_key_bindings
    # fzf: ctrl-r history, ctrl-t files, alt-c cd
    functions -q fzf_key_bindings; and fzf_key_bindings
    # Emacs-style keys in vi insert mode, like zsh.
    # At the end of the line, ctrl-f / ctrl-e / alt-f also accept the autosuggestion
    # (ctrl-f/ctrl-e accept all of it, alt-f accepts one word).
    bind -M insert ctrl-a beginning-of-line
    bind -M insert ctrl-e end-of-line
    bind -M insert ctrl-b backward-char
    bind -M insert ctrl-f forward-char
    bind -M insert ctrl-p up-or-search
    bind -M insert ctrl-n down-or-search
    bind -M insert alt-backspace backward-kill-word
end

# ─── Aliases (from .zshrc) ───────────────────────────────────────────
alias night 'redshift -P -O 2500'
alias light 'redshift -x'
alias pdf sioyek
alias lg lazygit
alias oc opencode
alias c claude
alias r clear
alias trash 'cd ~/.local/share/Trash/files/'
alias stredis 'sudo systemctl stop redis'
alias stpostgres 'sudo systemctl stop postgresql.service'
alias stdocker 'sudo systemctl stop docker.socket'
alias tok1 'xclip -selection clipboard < ~/work/token'
alias tok2 'xclip -selection clipboard < ~/work/tokenWork'

# ─── Abbreviations ───────────────────────────────────────────────────
# Abbrs expand in place when you hit space, so history holds the full command.

# daily log in the current dir
abbr -a logg 'nvim (date +%Y-%m-%d).md'

# navigation (fish already cds when you type a bare dir like `..`)
abbr -a ... 'cd ../..'
abbr -a .... 'cd ../../..'
abbr -a ll 'ls -lah'
abbr -a v nvim

# git (subset of oh-my-zsh's git plugin)
abbr -a g git
abbr -a gst 'git status'
abbr -a gss 'git status -s'
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gapa 'git add --patch'
abbr -a gc 'git commit -v'
abbr -a gcm --set-cursor 'git commit -m "%"'
abbr -a gca 'git commit -v --amend'
abbr -a gcan 'git commit --amend --no-edit'
abbr -a gco 'git checkout'
abbr -a gcb 'git checkout -b'
abbr -a gsw 'git switch'
abbr -a gswc 'git switch -c'
abbr -a gb 'git branch'
abbr -a gbd 'git branch -d'
abbr -a gd 'git diff'
abbr -a gds 'git diff --staged'
abbr -a gl 'git pull'
abbr -a gup 'git pull --rebase'
abbr -a gp 'git push'
abbr -a gpf 'git push --force-with-lease'
abbr -a gpsup 'git push --set-upstream origin (git branch --show-current)'
abbr -a gf 'git fetch'
abbr -a gfa 'git fetch --all --prune'
abbr -a glog 'git log --oneline --decorate --graph'
abbr -a gloga 'git log --oneline --decorate --graph --all'
abbr -a grb 'git rebase'
abbr -a grbi 'git rebase -i'
abbr -a grbc 'git rebase --continue'
abbr -a grba 'git rebase --abort'
abbr -a gsta 'git stash push'
abbr -a gstp 'git stash pop'
abbr -a gstl 'git stash list'
abbr -a grs 'git restore'
abbr -a grst 'git restore --staged'
abbr -a gcp 'git cherry-pick'
abbr -a gm 'git merge'

# docker
abbr -a d docker
abbr -a dps 'docker ps'
abbr -a dpsa 'docker ps -a'
abbr -a di 'docker images'
abbr -a dex 'docker exec -it'
abbr -a dlog 'docker logs -f'
abbr -a dc 'docker compose'
abbr -a dcu 'docker compose up -d'
abbr -a dcd 'docker compose down'
abbr -a dcl 'docker compose logs -f'

# systemd
abbr -a sc 'sudo systemctl'
abbr -a scs 'systemctl status'
abbr -a jf 'journalctl -f -u'

# node / pnpm
abbr -a p pnpm
abbr -a pi 'pnpm install'
abbr -a pd 'pnpm dev'
abbr -a nr 'npm run'

# go
abbr -a gor 'go run .'
abbr -a got 'go test ./...'
abbr -a gomt 'go mod tidy'

# rust
abbr -a cr 'cargo run'
abbr -a cb 'cargo build'
abbr -a ct 'cargo test'
abbr -a cl 'cargo clippy'
