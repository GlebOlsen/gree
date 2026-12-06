#!/bin/sh
set -eu

main() {
  [ "$(uname -s)" = Linux ] || { echo "gree: this installer is Linux only" >&2; exit 1; }
  dir=${GREE_DIR:-$HOME/.local/bin}
  url=https://github.com/GlebOlsen/gree/releases/latest/download/gree-linux-$(uname -m)
  mkdir -p "$dir"
  curl -fsSL "$url" -o "$dir/gree.tmp"
  chmod +x "$dir/gree.tmp"
  mv "$dir/gree.tmp" "$dir/gree"
  echo "installed $dir/gree"
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) echo "add $dir to your PATH" ;;
  esac
}

main
