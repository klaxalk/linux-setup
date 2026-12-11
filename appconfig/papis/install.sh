#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install papis?" y; then

  # install papis
  # cd $APP_PATH/../../submodules/papis/
  # make

  # sudo make install
  # sudo pip3 install --upgrade whoosh

  # clean up after the compilation
  # make clean
  # git clean -fd
  # git reset --hard

  pipx install papis

  install papis-zotero
  cd $APP_PATH/../../submodules/papis-zotero/
  sudo python3 setup.py install

  # symlink the settings
  rm -rf $HOME/.config/papis
  ln -sf $APP_PATH/papis $HOME/.config/papis

fi
