#!/usr/bin/env bash
#
# Automates dotfiles setup procedure. For each software: installs dependencies,
# creates symbolic links to the expected filepath and performs any extra setup.

set -o errexit

DOTFILES_DIR="$(dirname "$(realpath "$0")")"
CONFIG_DIR="$HOME"/.config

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
  ln --symbolic --interactive "$DOTFILES_DIR"/bash/bashrc "$HOME"/.bashrc
}

setup_xdg() {
  mkdir --parents "$CONFIG_DIR"
  ln --symbolic --interactive "$DOTFILES_DIR"/xdg/user-dirs.{conf,dirs} "$CONFIG_DIR"
}

setup_git() {
  mkdir --parents "$CONFIG_DIR"/git
  ln --symbolic --interactive "$DOTFILES_DIR"/git/{config,config-uni,ignore} "$CONFIG_DIR"/git
}

setup_neovim() {
  sudo pacman --sync --needed neovim

  mkdir --parents "$CONFIG_DIR"/nvim
  ln --symbolic --interactive "$DOTFILES_DIR"/neovim/init.lua "$CONFIG_DIR"/nvim
}

setup_taskwarrior() {
  sudo pacman --sync --needed task

  mkdir --parents "$CONFIG_DIR"/task
  ln --symbolic --interactive "$DOTFILES_DIR"/taskwarrior/taskrc "$CONFIG_DIR"/task
}

setup_alacritty() {
  sudo pacman --sync --needed alacritty

  # Install configuration dependency.
  sudo pacman --sync --needed ttf-jetbrains-mono

  mkdir --parents "$CONFIG_DIR"/alacritty
  ln --symbolic --interactive "$DOTFILES_DIR"/alacritty/alacritty.toml "$CONFIG_DIR"/alacritty
}

setup_qutebrowser() {
  sudo pacman --sync --needed qutebrowser

  mkdir --parents "$CONFIG_DIR"/qutebrowser
  ln --symbolic --interactive "$DOTFILES_DIR"/qutebrowser/config.py "$CONFIG_DIR"/qutebrowser
}

setup_awesomewm() {
  sudo pacman --sync --needed xorg-server awesome

  # Install configuration dependencies.
  sudo pacman --sync --needed vicious picom xorg-setxkbmap alsa-utils brightnessctl
  setup_yay
  yay --sync --needed terminus-font-ttf

  mkdir --parents "$CONFIG_DIR"/awesome
  ln --symbolic --interactive "$DOTFILES_DIR"/awesomewm/{rc,theme}.lua "$CONFIG_DIR"/awesome

  # Symlink the chosen wallpaper to the path expected by configuration.
  local chosen=kinneret.jpg
  ln --symbolic --interactive "$DOTFILES_DIR"/wallpapers/"$chosen" "$CONFIG_DIR"/awesome/wallpaper
}

setup_ly() {
  sudo pacman --sync --needed xorg-xauth ly

  sudo ln --symbolic --interactive "$DOTFILES_DIR"/ly/config.ini /etc/ly/config.ini

  # Swap the tty1 login prompt to Ly, as directed by the ArchWiki. Applies upon reboot.
  sudo systemctl enable ly@tty1.service
  sudo systemctl disable getty@tty1.service
}

main() {
  setup_bash
  setup_xdg
  setup_git
  setup_neovim
  setup_taskwarrior
  setup_alacritty
  setup_qutebrowser
  setup_awesomewm
  setup_ly

  echo "Dotfiles setup complete! Please reboot."
}

main
