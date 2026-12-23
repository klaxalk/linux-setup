#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install vimiv?" y; then

  # vimiv (GTK 3) is not packaged for Ubuntu 24.04 nor 26.04, build it from the submodule
  # python3-gi and gir1.2-gtk-3.0 provide the GTK bindings, gcc and python3-dev build its C extension
  sudo apt-get -y install python3-venv python3-dev python3-gi gir1.2-gtk-3.0 gcc

  VIMIV_SRC=$APP_PATH/../../submodules/vimiv
  VIMIV_VENV=/opt/vimiv

  # Ubuntu (since 24.04) does not allow pip to install into the system python (PEP 668),
  # so vimiv gets its own venv; --system-site-packages lets it use the apt-installed python3-gi
  [ ! -e $VIMIV_VENV/bin/pip ] && sudo python3 -m venv --system-site-packages $VIMIV_VENV

  # build from a temporary copy so that the submodule is not left with build artifacts
  BUILD_DIR=$(mktemp -d)
  cp -r $VIMIV_SRC/. $BUILD_DIR
  rm -rf $BUILD_DIR/.git
  sudo $VIMIV_VENV/bin/pip install --upgrade --no-cache-dir $BUILD_DIR
  # pip running as root leaves root-owned build files in the copy
  sudo rm -rf $BUILD_DIR

  sudo ln -sf $VIMIV_VENV/bin/vimiv /usr/local/bin/vimiv

  # the rest of upstream's 'make install': default config, desktop entry, man pages, icons
  cd $VIMIV_SRC
  sudo install -Dm644 config/vimivrc /etc/vimiv/vimivrc
  sudo install -Dm644 config/keys.conf /etc/vimiv/keys.conf
  sudo install -Dm644 vimiv.desktop /usr/share/applications/vimiv.desktop
  sudo install -Dm644 man/vimiv.1 /usr/share/man/man1/vimiv.1
  sudo gzip -n -9 -f /usr/share/man/man1/vimiv.1
  sudo install -Dm644 man/vimivrc.5 /usr/share/man/man5/vimivrc.5
  sudo gzip -n -9 -f /usr/share/man/man5/vimivrc.5
  sudo scripts/install_icons.sh ""

fi
