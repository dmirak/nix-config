#!/usr/bin/env bash
set -euo pipefail

link="$HOME/.config/niri/focus.kdl"

if [[ -L $link ]]; then
	rm "$link"
else
	ln -s "$HOME/nix-config/dotfiles/niri/focus-mode.kdl" "$link"
fi

niri msg action load-config-file
