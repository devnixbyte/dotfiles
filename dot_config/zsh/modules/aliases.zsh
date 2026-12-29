# Packages (pacman always runs with sudo)
alias pacman='sudo pacman'
alias refresh='pacman -Syy'
alias update='pacman -Syu'
alias fullupdate='pacman -Syyu'
alias install='pacman -S'

# Go up folders
alias ..='cd ..'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

# Listing files (colours: ~/.config/eza/theme.yml)
alias ls='eza --icons'
alias ll='ls -l'
alias la='ls -la'
alias l='eza -lh --icons --git -a'
alias lt='eza --tree --level=2 --long --icons --git'
alias ltree='eza --tree --level=2 --icons --git'
alias l.='eza -a | grep "^\."'   # hidden files only

# Shortcuts
alias c='clear'
alias xx='exit'
alias ff='fastfetch'
alias open='xdg-open'
alias nv='nvim'
alias hx='helix'
alias zed='zeditor'
alias jlab='jupyter-lab'
alias tmux='tmux -u'
alias btop='btop --force-utf'
alias cpp='g++ -std=c++20 -Wall -Wextra -Wpedantic -g -fsanitize=address,undefined'

# Type a file name to open it
alias -s {md,txt,log,json}=bat
alias -s {go,rs,py,js,ts}='$EDITOR'
