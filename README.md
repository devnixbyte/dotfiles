# dotfiles

My dotfiles, now managed with [chezmoi](https://www.chezmoi.io/).

## What's inside

- **zsh**: `~/.zshrc` loads `~/.config/zsh/zshrc.zsh`, which loads the files in `~/.config/zsh/modules`
- **starship**: prompt, in `~/.config/starship/starship.toml`
- **ghostty**: terminal, in `~/.config/ghostty/config`
- **fastfetch**: system info in two boxes, in `~/.config/fastfetch`. Change the rows in `two-left.jsonc` and `two-right.jsonc`
- **qBittorrent**: settings and the Everforest theme, in `~/.config/qBittorrent`. The settings are only written if you have none yet, and the WebUI login is not included
- **yazi**: file manager with an Everforest theme and its plugins, in `~/.config/yazi`

## Install

`chezmoi apply` overwrites existing files with the same names, so back yours up first.

```sh
chezmoi init devnixbyte
chezmoi diff     # see what would change
chezmoi apply
```

## Update

```sh
chezmoi update
```
