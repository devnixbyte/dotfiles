# Prompt
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
_source_cached starship init zsh --print-full-init

# Smart cd (zoxide)
_source_cached zoxide init --cmd cd zsh
