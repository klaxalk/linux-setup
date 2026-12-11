#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install urxvt?" y; then

  # install urvxt
  sudo apt-get -y install rxvt-unicode

  EXTENSION_PATH="/usr/lib/x86_64-linux-gnu/urxvt/perl"
  sudo mkdir -p $EXTENSION_PATH

  # link extensions
  for file in `ls $APP_PATH/extensions/`; do
    sudo ln -fs $APP_PATH/extensions/$file $EXTENSION_PATH/$file
  done

fi
