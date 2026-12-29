# Extract any archive: ex <file> [more files]
function ex {
  if [[ -z "$1" ]]; then
    # Display usage if no parameters are given
    echo "Usage: ex <path/file_name>.<zip|rar|bz2|gz|tar|tbz2|tgz|Z|7z|xz|ex|tar.bz2|tar.gz|tar.xz>"
    echo "       ex <path/file_name_1.ext> [path/file_name_2.ext] [path/file_name_3.ext]"
  else
    for n in "$@"
    do
      if [[ -f "$n" ]]; then
        case "${n%,}" in
          *.cbt|*.tar.zst|*.tar.bz2|*.tar.gz|*.tar.xz|*.tbz2|*.tgz|*.txz|*.tar)
                       tar xvf "$n"       ;;
          *.lzma)      unlzma "$n"        ;;
          *.bz2)       bunzip2 "$n"       ;;
          *.cbr|*.rar) unrar x -ad "$n"   ;;
          *.gz)        gunzip "$n"        ;;
          *.cbz|*.epub|*.zip) unzip "$n"  ;;
          *.z|*.Z)     uncompress "$n"    ;;
          *.7z|*.arj|*.cab|*.cb7|*.chm|*.deb|*.dmg|*.iso|*.lzh|*.msi|*.pkg|*.rpm|*.udf|*.wim|*.xar)
                       7z x "$n"          ;;
          *.xz)        unxz "$n"          ;;
          *.exe)       7z x "$n"          ;;
          *.cpio)      cpio -id < "$n"    ;;
          *.cba|*.ace) unace x "$n"       ;;
          *)
                       echo "ex: '$n' - unknown archive method"
                       return 1
                       ;;
        esac
      else
        echo "'$n' - file does not exist"
        return 1
      fi
    done
  fi
}

# Open yazi, and stay in the folder you quit from
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# List Jupyter kernels / remove one: jkr <name>
# (jupyter-kernelspec isn't on PATH, so find it next to jupyter-lab)
_kernelspec() { "${commands[jupyter-lab]:A:h}/jupyter-kernelspec" "$@" }
jk()  { _kernelspec list }
jkr() { _kernelspec uninstall "$1" }
