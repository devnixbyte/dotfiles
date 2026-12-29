HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=$HISTSIZE

setopt share_history          # share history between open terminals
setopt hist_ignore_all_dups   # keep only the newest copy of a command
setopt hist_save_no_dups      # don't save duplicates
setopt hist_find_no_dups      # don't show duplicates when searching
setopt hist_ignore_space      # commands starting with a space aren't saved
