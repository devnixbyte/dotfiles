# Helper: run a tool's init script from a saved copy (faster startup).
# The copy is refreshed when the tool is updated.
_source_cached() {
  local bin="${commands[$1]}" file="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/${(j:_:)@//[^a-zA-Z0-9]/}.zsh"
  [[ -n "$bin" ]] || return
  if [[ ! -s "$file" || "$bin" -nt "$file" || "${bin:A}" -nt "$file" ]]; then
    mkdir -p "${file:h}"
    "$@" >| "$file.$$" && mv -f "$file.$$" "$file" || { rm -f "$file.$$"; return 1; }
  fi
  source "$file"
}
