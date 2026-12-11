#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install TMUX?" y; then

  echo Installing tmux

  sudo apt-get -y install tmux tmuxinator

  #############################################
  # add TMUX enable/disable to .bashrc
  #############################################

  num=`cat ~/.bashrc | grep "RUN_TMUX" | wc -l`
  if [ "$num" -lt "1" ]; then

    if ask "Do you want to run TMUX automatically with every terminal?" y; then
      run_tmux=true
    else
      run_tmux=false
    fi

    echo "
# run Tmux automatically in every normal terminal
export RUN_TMUX=$run_tmux" >> ~/.bashrc

    echo "Setting variable RUN_TMUX to $run_tmux in .bashrc"
  fi

fi
