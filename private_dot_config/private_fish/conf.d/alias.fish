# cat replacement
function cat --description 'cat with bat fallback'
    if command -q bat
        command bat -p $argv
    else
        command cat $argv
    end
end
# LS alias
alias ls='lsd'

# ip colors
alias ip='ip -c'

# Kubernetes
alias k='kubectl'
alias kctx='kubectx'
alias kns='kubens'

# kitty alias
alias icat='kitten icat'
alias diff='kitten diff'

# TTY Clock
alias clock 'tty-clock -sxcbD -d 0.99s'

# Bat help color
abbr -a --position anywhere -- --help '--help | bat -plhelp'
abbr -a --position anywhere -- -h '-h | bat -plhelp'

# Git diff
function batdiff --description "Better Git diff with batcat"
    git diff --name-only --relative --diff-filter=d | xargs bat --diff
end

# Add tree cmd
function tree --description 'Tree files with LSD'
    ls --tree $argv
end
