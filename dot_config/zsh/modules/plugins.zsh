# zinit (plugin manager), installed automatically if missing
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Plugins load right after the first prompt is drawn, so the prompt appears
# immediately. Same plugins, same order as a normal load.
_load_plugins() {
  source "${ZINIT_HOME}/zinit.zsh"
  autoload -Uz _zinit

  # Plugins
  zinit light zsh-users/zsh-syntax-highlighting
  zinit light zsh-users/zsh-completions
  zinit light zsh-users/zsh-autosuggestions
  zinit light Aloxaf/fzf-tab

  # Oh My Zsh snippets
  zinit snippet OMZL::git.zsh
  zinit snippet OMZP::git
  zinit snippet OMZP::sudo
  zinit snippet OMZP::archlinux
  zinit snippet OMZP::command-not-found

  # Not installed, so not loaded: add OMZP::aws, kubectl or kubectx here if needed
  zinit snippet OMZP::extract       # Universal extract command
  zinit snippet OMZP::copyfile      # Copy file contents to clipboard
  zinit snippet OMZP::copypath      # Copy current path to clipboard

  # Load completions
  # Full check when the cache is over a day old or a completion folder changed;
  # otherwise use the cache as is.
  autoload -Uz compinit
  local dump="${ZDOTDIR:-$HOME}/.zcompdump" dir
  local -a fresh=( ${dump}(Nmh-24) )
  for dir in $fpath; do [[ "$dir" -nt "$dump" ]] && fresh=(); done
  if (( $#fresh )); then
    compinit -C -d "$dump"
  else
    compinit -d "$dump"
    touch "$dump"
  fi
  (( ${+_comps} )) && _comps[zinit]=_zinit

  zinit cdreplay -q

  # Annexes used by zinit when installing plugins
  zinit light-mode for \
      zdharma-continuum/zinit-annex-as-monitor \
      zdharma-continuum/zinit-annex-bin-gem-node \
      zdharma-continuum/zinit-annex-patch-dl \
      zdharma-continuum/zinit-annex-rust

  # fzf goes after fzf-tab so Tab keeps working the same way
  _source_cached fzf --zsh
  # zoxide itself loads early; its completion needs compinit
  (( ${+functions[__zoxide_z_complete]} )) && compdef __zoxide_z_complete cd
}

if [[ -o zle && -z "$ZSH_EXECUTION_STRING" ]]; then
  _load_plugins_once() {
    zle -F $1
    exec {_load_plugins_fd}<&-
    unset _load_plugins_fd
    unfunction _load_plugins_once
    _load_plugins
    unfunction _load_plugins
    (( ${+functions[_zsh_autosuggest_start]} )) && _zsh_autosuggest_start
    zle -R
  }
  # Runs as soon as the prompt is on screen and zsh is waiting for a key
  exec {_load_plugins_fd}< <(:)
  zle -F $_load_plugins_fd _load_plugins_once
else
  _load_plugins   # e.g. zsh -ic 'some-alias'
fi
