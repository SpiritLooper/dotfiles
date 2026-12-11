# cat replacement
alias cat='bat -p'

# LS replacement
alias ls='lsd'

# Kubernetes
alias k='kubectl'
alias kctx='kubectx'
alias kns='kubens'

# Kitty
alias icat='kitten icat'
alias diff='kitten diff'

# ip colors
alias ip='ip -c'

# TTY Clock
alias clock='tty-clock -sxcbD -d 0.99s'

# bat help color
alias bathelp='bat --plain --language=help'
help() {
    "$@" --help 2>&1 | bathelp
}

# Git diff avec bat
batdiff() {
    git diff --name-only --relative --diff-filter=d | xargs bat --diff
}

# Tree avec lsd
tree() {
    ls --tree "$@"
}
