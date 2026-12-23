#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install Docker?" y; then

  # the Ubuntu packages conflict with those from Docker's own repository, so keep the latter if present
  if dpkg-query -W -f='${db:Status-Status}\n' docker-ce 2>/dev/null | grep -qx "installed"; then
    echo "docker-ce is already installed, keeping it"
  else
    sudo apt-get -y install docker.io docker-buildx docker-compose-v2
  fi

  # membership in the docker group is equivalent to having root access
  user_name="$(id -un)"
  if [ "$user_name" != "root" ] && ! id -nG "$user_name" | grep -qw "docker"; then
    if ask "Add $user_name to the docker group (docker without sudo, root-equivalent)?" y; then
      sudo usermod -aG docker "$user_name"
      echo "Log out and back in to use docker without sudo."
    fi
  fi

fi
