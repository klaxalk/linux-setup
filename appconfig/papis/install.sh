#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install papis?" y; then

  # pipx may already be installed some other way (e.g. pip --user, see appconfig/python)
  export PATH="$HOME/.local/bin:$PATH"
  command -v pipx > /dev/null || sudo apt-get -y install pipx

  PAPIS_SRC=$APP_PATH/../../submodules/papis
  ZOTERO_SRC=$APP_PATH/../../submodules/papis-zotero

  # build from temporary copies so that the submodules are not left with build artifacts
  BUILD_DIR=$(mktemp -d)
  git -C $PAPIS_SRC archive --prefix=papis/ HEAD | tar -x -C $BUILD_DIR
  git -C $ZOTERO_SRC archive --prefix=papis-zotero/ HEAD | tar -x -C $BUILD_DIR

  # install our fork of papis (upstream v0.16.1 + 'addto --copy-pdf', keeps absolute file paths)
  # into its own venv, replacing any upstream papis
  pipx install --force $BUILD_DIR/papis

  # papis-zotero is a plugin, it has to live in the same venv as papis
  # the submodule has to match the fork's papis version (0.4.0 requires papis 0.16),
  # otherwise pip replaces the fork with upstream papis from PyPI
  pipx inject --force papis $BUILD_DIR/papis-zotero

  rm -rf $BUILD_DIR

  # symlink the settings
  rm -rf $HOME/.config/papis
  ln -sf $APP_PATH/papis $HOME/.config/papis

fi
