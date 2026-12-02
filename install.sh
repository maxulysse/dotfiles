#!/usr/bin/env bash
# Symlink every dotfile at the root of this repo into $HOME.
# A real file already in $HOME is kept as <file>.bak.
set -euo pipefail

dir=$(cd "$(dirname "$0")" && pwd)

for src in "$dir"/.[!.]*; do
    f=$(basename "$src")
    case $f in .git | .gitignore) continue ;; esac
    if [ -e "$HOME/$f" ] && [ ! -L "$HOME/$f" ]; then
        mv "$HOME/$f" "$HOME/$f.bak"
    fi
    ln -sfn "$src" "$HOME/$f"
    echo "$HOME/$f -> $src"
done
