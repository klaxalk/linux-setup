#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install vim-stream?" y; then

  # install vim-stream
  sudo cp $APP_PATH/../../submodules/vim-stream/vims /usr/bin

fi
