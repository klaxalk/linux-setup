#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install grub-customizer?" y; then

  sudo add-apt-repository -y ppa:danielrichter2007/grub-customizer
  sudo apt-get -y update

  sudo apt-get -y install grub-customizer

fi
