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

setup_xdg() {
  mkdir --parents "$CONFIG_DIR"
  ln --symbolic --force "$DOTFILES_DIR"/xdg/user-dirs.{conf,dirs} "$CONFIG_DIR"
}

setup_git() {
  mkdir --parents "$CONFIG_DIR"/git
  ln --symbolic --force "$DOTFILES_DIR"/git/{config,config-uni,ignore} "$CONFIG_DIR"/git
}

main() {
  setup_bash
  setup_xdg
  setup_git

  echo "Dotfiles setup complete! Please reboot."
}

main
