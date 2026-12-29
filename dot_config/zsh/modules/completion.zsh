# Match lowercase to uppercase, and let fzf-tab show the menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu no

# File colours, same as ls: green folders, aqua links, orange programs
zstyle ':completion:*' list-colors \
  'di=1;38;2;167;192;128' 'ln=38;2;131;192;146' 'ex=1;38;2;230;152;117'

# Preview folder contents when completing cd
zstyle ':fzf-tab:complete:(cd|__zoxide_z):*' fzf-preview \
  'eza -1 --icons --color=always -- $realpath'
