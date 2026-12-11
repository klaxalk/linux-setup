#!/bin/bash

set -e

trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'echo "$0: \"${last_command}\" command failed with exit code $?"' ERR

# get the path to this script
APP_PATH=`dirname "$0"`
APP_PATH=`( cd "$APP_PATH" && pwd )`

unattended=0
subinstall_params=""
for param in "$@"
do
  echo $param
  if [ "$param" = "--unattended" ]; then
    echo "installing in unattended mode"
    unattended=1
    subinstall_params="--unattended"
  fi
done

default=y
while true; do
  if [[ "$unattended" == "1" ]]
  then
    resp=$default
  else
    [[ -t 0 ]] && { read -t 10 -n 2 -p $'\e[1;32mInstall Python? [y/n] (default: '"$default"$')\e[0m\n' resp || resp=$default ; }
  fi
  response=`echo $resp | sed -r 's/(.*)$/\1=/'`

  if [[ $response =~ ^(y|Y)=$ ]]
  then

    # sudo apt-get -y install python3 python3-pip pipx python-is-python3 python3-venv

    # # install pipx using pipx
    # pipx ensurepath
    # pipx install pipx
    # sudo apt-get -y purge --autoremove pipx

    # sudo ~/.local/bin/pipx install pipx --global 

    # source ~/.bashrc

    # pipx uninstall pipx

    # source ~/.bashrc

    # pipx ensurepath
    # sudo pipx ensurepath --global

    # 1. Remove any broken or old installations
    sudo apt-get -y purge --autoremove pipx
    
    # 2. Reinstall required Python tools
    sudo apt-get -y update
    sudo apt-get -y install -y python3 python3-pip python3-venv python-is-python3
    
    # 3. Install pipx via pip (user-level)
    python3 -m pip install --user pipx --break-system-packages
    
    # 4. Ensure the path to ~/.local/bin is active
    python3 -m pipx ensurepath

    break
  elif [[ $response =~ ^(n|N)=$ ]]
  then
    break
  else
    echo " What? \"$resp\" is not a correct answer. Try y+Enter."
  fi
done
