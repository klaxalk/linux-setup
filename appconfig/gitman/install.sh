#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install gitman?" y; then

  # pipx installed by appconfig/python lives in ~/.local/bin, which is not on PATH until a new shell
  export PATH="$HOME/.local/bin:$PATH"
  command -v pipx > /dev/null || sudo apt-get -y install pipx

  pipx install gitman

fi
