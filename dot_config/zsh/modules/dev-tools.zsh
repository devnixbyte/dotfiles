# Node (nvm)
export NVM_DIR="$HOME/.nvm"
# Loading nvm.sh is slow, so put the default node on PATH directly
# and only load nvm itself the first time `nvm` is run.
() {
  local ver
  local -a dirs
  [[ -r "$NVM_DIR/alias/default" ]] && ver="$(<"$NVM_DIR/alias/default")"
  ver="${ver#v}"
  if [[ "$ver" == <->(|.<->)(|.<->) ]]; then
    # newest installed version matching the default alias
    dirs=("$NVM_DIR"/versions/node/v${ver}(|.*)/bin(N/nOn))
  fi
  if (( $#dirs )); then
    export NVM_BIN="$dirs[1]"
    export PATH="$NVM_BIN:$PATH"
    nvm() {
      unfunction nvm
      \. "$NVM_DIR/nvm.sh" --no-use
      [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
      nvm "$@"
    }
  elif [[ -s "$NVM_DIR/nvm.sh" ]]; then
    # default is something like "lts/*" or "node": let nvm resolve it
    \. "$NVM_DIR/nvm.sh"
  fi
}

# Conda: sourcing this file is much faster than `conda shell.zsh hook`.
# Running `conda init` again would bring the slow version back.
if [[ -f /opt/miniconda3/etc/profile.d/conda.sh ]]; then
  source /opt/miniconda3/etc/profile.d/conda.sh
fi

# Python: turn on a project's .venv when you cd into it, and off when you leave
_auto_venv() {
  if [[ -n "$VIRTUAL_ENV" && "${PWD:A}/" != "${VIRTUAL_ENV:h:A}/"* ]]; then
    (( ${+functions[deactivate]} )) && deactivate
  fi
  [[ -n "$VIRTUAL_ENV" ]] && return

  local dir="$PWD"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/.venv/bin/activate" ]]; then
      source "$dir/.venv/bin/activate"
      return
    fi
    dir="${dir:h}"
  done
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _auto_venv
