#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install Silver searcher?" y; then

  echo "$0: Installing silver searcher"

  sudo apt-get -y install automake pkg-config libpcre3-dev zlib1g-dev liblzma-dev

  # instal tmux
  cd $APP_PATH/../../submodules/the_silver_searcher
  ./build.sh
  sudo make install

fi
