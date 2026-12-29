bindkey -e                            # Emacs-style keys
bindkey '^p' history-search-backward  # Ctrl+P / Ctrl+N: search by what's typed
bindkey '^n' history-search-forward
bindkey '^[w' kill-region             # Alt+W: cut selection
bindkey ' ' magic-space               # Space expands !! and !$

# Ctrl+X Ctrl+E: edit the current command in $EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Git: Ctrl+X, then g, then a letter
bindkey -s '^Xgc' 'git commit -m ""\C-b'   # commit, cursor inside the quotes
bindkey -s '^Xgp' 'git push origin '
bindkey -s '^Xgs' 'git status\n'
bindkey -s '^Xgl' 'git log --oneline -n 10\n'
