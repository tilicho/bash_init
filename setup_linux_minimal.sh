#!/bin/sh
set -e

apt-get update
PACKAGES="git zsh tmux ncdu neovim neofetch mc ncdu python3 htop silversearcher-ag rename coreutils fzf tldr lf curl wget build-essential pkg-config mosh fail2ban"

for pkg in $PACKAGES; do
  echo "Installing $pkg..."
  if apt install -y "$pkg"; then
    echo "Success: $pkg"
  else
    echo "Failed: $pkg"
  fi
done

sh vim_install.sh
cp .aliases .gitconfig .screenrc .tmux.conf .tmux.remote.conf .vimrc .vimrc_plug .zshrc ../
chsh -s /bin/zsh
