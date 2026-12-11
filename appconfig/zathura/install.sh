#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install Zathura?" y; then

  sudo apt-get -y install zathura

  mkdir -p ~/.config/zathura

fi
