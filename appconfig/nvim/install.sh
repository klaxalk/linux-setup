#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install neovim?" y; then

  echo Setting up neovim

  # install neovim
  sudo apt-get -y install neovim

  # set vim as a default git mergetool
  git config --global merge.tool nvimdiff

  # link the configuration
  mkdir -p ~/.config/nvim
  ln -sf $APP_PATH/dotvim/* ~/.config/nvim/

  # install coc.nvim dependencies
  sudo apt-get -y install nodejs npm

  # cland for c++ in coc.nvim
  sudo apt-get -y install clangd clang-format

  # used as a grepper for telescope.nvim
  sudo apt-get -y install ripgrep

  # updated new plugins and clean old plugins
  /usr/bin/nvim -E -c "let g:user_mode=1" -c "so $APP_PATH/dotvimrc" -c "PlugInstall" -c "wqa" || echo "It normally returns >0"

  # link the ultisnips snippets and coc config
  # [ -e ~/.config/coc/ultisnips ] && rm -rf ~/.config/coc/ultisnips
  ln -sf $APP_PATH/coc -T ~/.config/coc
  ln -sf $APP_PATH/coc/coc-settings.json -t ~/.config/nvim

  echo "All extensions installed!"

fi
