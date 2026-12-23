#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install Nix (with flakes)?" y; then

  # keep Nix installed by the upstream installer, the Ubuntu packages would share /nix with it
  if [ -x /nix/var/nix/profiles/default/bin/nix ]; then
    echo "Nix from the upstream installer is already present, keeping it"
  else
    sudo apt-get -y install nix-bin nix-setup-systemd
  fi

  # flakes and the "nix" command are still marked as experimental
  if ! grep -qsE '^[[:space:]]*(extra-)?experimental-features[[:space:]]*=.*flakes' /etc/nix/nix.conf; then
    echo "Enabling flakes in /etc/nix/nix.conf"
    sudo mkdir -p /etc/nix
    printf '\nextra-experimental-features = nix-command flakes\n' | sudo tee -a /etc/nix/nix.conf > /dev/null
  fi

  # the Ubuntu packages let only the nix-users group talk to the daemon
  user_name="$(id -un)"
  if [ "$user_name" != "root" ] && getent group nix-users > /dev/null && ! id -nG "$user_name" | grep -qw "nix-users"; then
    sudo usermod -aG nix-users "$user_name"
    echo "Log out and back in to use nix."
  fi

fi
