#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install zshell?" y; then

  sudo apt-get -y install zsh

  # install oh-my-zsh
  [ ! -e "$HOME/.oh-my-zsh" ] && sh -c "$(wget https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh -O -) --unattended --keep-zshrc --skip-chsh"

  # symlink plugins
  if [ ! -e $HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
    ln -sf $APP_PATH/../../submodules/zsh-syntax-highlighting $HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
  fi

  # symlink the .zshrc
  num=`cat $HOME/.zshrc | grep "dotzshrc" | wc -l`
  if [ "$num" -lt "1" ]; then
    cp $APP_PATH/dotzshrc_template $HOME/.zshrc
  fi

fi
