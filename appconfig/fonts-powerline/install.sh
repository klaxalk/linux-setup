#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install powerline fonts?" y; then

  echo Setting up powerline fonts

  cd $APP_PATH/../../submodules/fonts

  # apply our patch to change the font installation dir
  # git apply $APP_PATH/patch.patch

  ./install.sh

  # make Terminus work
  mkdir -p ~/.config/fontconfig/conf.d
  cp fontconfig/50-enable-terminess-powerline.conf ~/.config/fontconfig/conf.d
  fc-cache -vf

  # undo the patch
  # git reset --hard
  cd $APP_PATH

fi
