#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install modified keyboard rules (qwerty, capslock=esc)?" y; then

  echo Setting up keyboard rules

  # copy modified keyboard default file
  sudo cp "$APP_PATH/keyboard" /etc/default/keyboard

fi
