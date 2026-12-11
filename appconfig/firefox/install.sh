#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install snap-less Firefox?" y; then

  echo "Adding the official mozilla PPA repository"
  sudo add-apt-repository ppa:mozillateam/ppa

  echo "Setting priority for installing Firefox from the PPA"
  echo '
Package: *
Pin: release o=LP-PPA-mozillateam
Pin-Priority: 1001

Package: firefox
Pin: version 1:1snap*
Pin-Priority: -1
  ' | sudo tee /etc/apt/preferences.d/mozilla-firefox

  echo "Removing the snap version of Firefox"
  # sudo rm -f /etc/apparmor.d/usr.bin.firefox 
  # sudo rm -f /etc/apparmor.d/local/usr.bin.firefox

  # sudo systemctl stop var-snap-firefox-common-host\\x2dhunspell.mount
  # sudo systemctl disable var-snap-firefox-common-host\\x2dhunspell.mount
  sudo snap remove firefox
  sudo apt-get remove -y firefox

  sudo apt-get install -y firefox

  echo "Disabling unattended upgrades to avoid reinstalling the snap Firefox"
  echo 'Unattended-Upgrade::Allowed-Origins:: "LP-PPA-mozillateam:${distro_codename}";' | sudo tee /etc/apt/apt.conf.d/51unattended-upgrades-firefox

fi
