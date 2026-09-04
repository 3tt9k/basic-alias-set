# shellcheck shell=bash
# Listing and search replacements.
# Interactive shells only: sourcing this from a script would change its tools.

case $- in
    *i*) ;;
    *) return 0 ;;
esac

# Colour flags differ between GNU and BSD userlands; edit the two lines below.
alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias ll='ls -lh'
alias la='ls -lah'
alias lt='ls -lht'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias h='history | tail -n 30'

# Case-insensitive search without retyping the flags.
alias grepi='grep -i'
alias grepr='grep -rIn --exclude-dir=.git'
