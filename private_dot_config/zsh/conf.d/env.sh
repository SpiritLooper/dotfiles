# Utiliser bat pour afficher les pages de manuel
export MANPAGER="bat -plman"

# Pager par défaut
export PAGER="bat --style=-grid,-header-filename,-numbers"
export DELTA_PAGER="less -R"

# Type de terminal
export TERM="xterm-256color"

# GPG Key sign env
export GPG_TTY=$(tty)
