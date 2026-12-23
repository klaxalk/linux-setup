#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install ranger?" y; then

  sudo apt-get -y install caca-utils libimage-exiftool-perl w3m w3m-img

  # Matej: no need to build ranger on 24.04/26.04 anymore, can be installed as deb package
  # cd $APP_PATH/../../submodules/ranger
  # sudo python setup.py install --optimize=1 --record=install_log.txt
  sudo apt-get -y install ranger

  mkdir -p ~/.config/ranger

  ln -fs $APP_PATH/rifle.conf ~/.config/ranger/rifle.conf
  ln -fs $APP_PATH/commands.py ~/.config/ranger/commands.py
  ln -fs $APP_PATH/rc.conf ~/.config/ranger/rc.conf
  ln -fs $APP_PATH/scope.sh ~/.config/ranger/scope.sh

fi
