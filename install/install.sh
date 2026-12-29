#!/usr/bin/env bash
# Links repository configs to their Linux/WSL destinations.
# Existing non-link destinations are moved to <destination>.bak-<timestamp> first.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

links=(
    "shared/nvim|$HOME/.config/nvim"
    "linux/zsh/.zshrc|$HOME/.zshrc"
    "linux/alacritty|$HOME/.config/alacritty"
    "linux/dunst|$HOME/.config/dunst"
    "linux/fontconfig|$HOME/.config/fontconfig"
    "linux/gtk-3.0|$HOME/.config/gtk-3.0"
    "linux/i3|$HOME/.config/i3"
    "linux/pulse|$HOME/.config/pulse"
    "linux/rofi|$HOME/.config/rofi"
)

for pair in "${links[@]}"; do
    src="$root/${pair%%|*}"
    dst="${pair#*|}"
    if [ ! -e "$src" ]; then
        echo "skip (missing source): ${pair%%|*}"
        continue
    fi

    if [ -L "$dst" ]; then
        if [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
            echo "ok: $dst"
            continue
        fi
        rm "$dst"
    elif [ -e "$dst" ]; then
        backup="$dst.bak-$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$backup"
        echo "backup: $dst -> $backup"
    fi

    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked: $dst -> $src"
done
