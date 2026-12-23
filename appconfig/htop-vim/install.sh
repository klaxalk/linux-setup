#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Set up htop-vim?" y; then

  # remove the normal htop
  sudo apt-get -y remove htop

  # build dependencies
  sudo apt-get -y install build-essential autoconf automake libtool pkg-config libncurses-dev

  cd $APP_PATH/../../submodules/htop-vim

  ./autogen.sh
  ./configure && make

  sudo make install

fi
