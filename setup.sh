#!/usr/bin/env bash
#
# Automates dotfiles setup procedure. For each software: installs dependencies,
# creates symbolic links to the expected filepath and performs any extra setup.

set -o errexit

DOTFILES_DIR="$(dirname "$(realpath "$0")")"
CONFIG_DIR="$HOME/.config"

# Builds yay from source in a temporary directory, to install AUR packages.
setup_yay() {
  sudo pacman --sync --needed base-devel git

  local build
  build="$(mktemp --directory)"

  git clone https://aur.archlinux.org/yay.git "$build"
  (cd "$build" && makepkg --syncdeps --install)
  rm --recursive --force "$build"
}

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

setup_neovim() {
  sudo pacman --sync --needed neovim

  mkdir --parents "$CONFIG_DIR"/nvim
  ln --symbolic --force "$DOTFILES_DIR"/neovim/init.lua "$CONFIG_DIR"/nvim
}

setup_taskwarrior() {
  sudo pacman --sync --needed task

  mkdir --parents "$CONFIG_DIR"/task
  ln --symbolic --force "$DOTFILES_DIR"/taskwarrior/taskrc "$CONFIG_DIR"/task
}

setup_alacritty() {
  sudo pacman --sync --needed alacritty ttf-jetbrains-mono

  mkdir --parents "$CONFIG_DIR"/alacritty
  ln --symbolic --force "$DOTFILES_DIR"/alacritty/alacritty.toml "$CONFIG_DIR"/alacritty
}

setup_qutebrowser() {
  sudo pacman --sync --needed qutebrowser

  mkdir --parents "$CONFIG_DIR"/qutebrowser
  ln --symbolic --force "$DOTFILES_DIR"/qutebrowser/config.py "$CONFIG_DIR"/qutebrowser
}

main() {
  setup_yay
  setup_bash
  setup_xdg
  setup_git
  setup_neovim
  setup_taskwarrior
  setup_alacritty
  setup_qutebrowser

  echo "Dotfiles setup complete! Please reboot."
}

main
