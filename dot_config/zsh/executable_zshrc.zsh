# Loads the files in modules/, in this order.
# To add your own: create modules/<name>.zsh and add its name here.

zsh_modules=(
  cache         # faster startup for tools (keep first)
  environment   # default programs, PATH
  history       # command history
  aliases       # short names for commands
  functions     # ex, y, jk, jkr
  dev-tools     # node, conda, python .venv
  plugins       # zinit plugins, fzf
  completion    # Tab completion look
  keybindings   # keyboard shortcuts
  prompt        # starship, zoxide (keep last)
)

for module in $zsh_modules; do
  source "$HOME/.config/zsh/modules/$module.zsh"
done
unset module zsh_modules
