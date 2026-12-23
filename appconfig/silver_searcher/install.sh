#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install Silver searcher?" y; then

  echo "$0: Installing silver searcher"

  # Ubuntu packages ag (2.2.0, the same version as the submodule) on 24.04 and 26.04;
  # building it from the submodule needs libpcre3-dev, which 26.04 no longer has
  sudo apt-get -y install silversearcher-ag

  # remove an older ag built from the submodule, it would shadow the packaged one
  if [ -e /usr/local/bin/ag ]; then
    sudo rm -f /usr/local/bin/ag /usr/local/share/man/man1/ag.1
    sudo rm -f /usr/local/share/bash-completion/completions/ag /usr/local/share/zsh/site-functions/_the_silver_searcher
  fi

fi
