#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install gitman?" y; then

  pipx install gitman

fi
