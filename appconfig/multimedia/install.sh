#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install multimedia support (editors, players, ...)?" n; then

  # for video, photo, audio, ..., viewing and editing
  sudo apt-get -y install gimp vlc ffmpeg audacity rawtherapee hugin pavucontrol

  # for screencasting
  sudo add-apt-repository -y ppa:obsproject/obs-studio
  sudo apt-get -y install obs-studio screenkey

fi
