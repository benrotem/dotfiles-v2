#!/usr/bin/env bash
#
# Automates dotfiles setup procedure. For each software: installs dependencies,
# creates symbolic links to the expected filepath and performs any extra setup.

set -o errexit

DOTFILES_DIR="$(dirname "$(realpath "$0")")"
CONFIG_DIR="$HOME/.config"

setup_bash() {
  ln --symbolic --force "$DOTFILES_DIR"/bashrc "$HOME"/.bashrc
}

main() {
  setup_bash

  echo "Dotfiles setup complete! Please reboot."
}

main
