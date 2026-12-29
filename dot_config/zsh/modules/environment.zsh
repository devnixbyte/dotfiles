# Default programs
export EDITOR=helix
export VISUAL=helix
export BROWSER=zen-browser

# PATH: no duplicates, and folders that don't exist are skipped
typeset -U path PATH
path=(
  ~/.opencode/bin(N-/)
  ~/.local/bin(N-/)
  ~/.cargo/bin(N-/)
  $path
)
