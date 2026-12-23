#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install i3?" y; then

  sudo apt-get -y install i3-wm i3lock rofi libx11-dev

  # build dependencies of i3blocks, light and xkblayout-state (compiled from the submodules below)
  sudo apt-get -y install build-essential autoconf automake libtool pkg-config

  # required for i3-layout-manager
  sudo apt-get -y install jq xdotool libx11-dev x11-xserver-utils indent libanyevent-i3-perl

  if [ "$unattended" == "0" ]; # if running interactively
  then
    # install graphical X11 graphical backend with lightdm loading screen
    echo ""
    echo "-----------------------------------------------------------------"
    echo "Installing lightdm login manager. It might require manual action."
    echo "-----------------------------------------------------------------"
    echo "If so, please select \"lightdm\", after hitting Enter"
    echo ""
    echo "Waiting for Enter..."
    echo ""
    read
  fi

  sudo apt-get -y install lightdm

  echo "Compiling i3blocks from source"

  cd $APP_PATH/../../submodules/i3blocks
  ./autogen.sh
  ./configure
  make -j4
  sudo make install
  git clean -fd
  cd $APP_PATH

  # for battery status in i3blocks
  sudo apt-get -y install acpi

  # for cpu usage in i3blocks
  sudo apt-get -y install sysstat

  # for brightness and volume control
  sudo apt-get -y install alsa-utils pulseaudio-utils feh arandr

  # for setting up desktop wallpaper
  sudo apt-get -y install feh

  # for making gtk look better
  sudo apt-get -y install lxappearance

  # symlink settings folder
  if [ ! -e ~/.i3 ]; then
    ln -sf $APP_PATH/doti3 ~/.i3
  fi

  # copy i3 config file
  cp $APP_PATH/doti3/config_git ~/.i3/config
  cp $APP_PATH/doti3/i3blocks.conf_git ~/.i3/i3blocks.conf
  cp $APP_PATH/i3blocks/wifi_git $APP_PATH/i3blocks/wifi
  cp $APP_PATH/i3blocks/battery_git $APP_PATH/i3blocks/battery

  # copy fonts
  # fontawesome 4.7
  mkdir -p ~/.fonts
  cp $APP_PATH/fonts/* ~/.fonts/

  # link fonts.conf file
  mkdir -p ~/.config/fontconfig
  ln -sf $APP_PATH/fonts.conf ~/.config/fontconfig/fonts.conf

  # install useful gui utils
  sudo apt-get -y install systemd

  if ask "Install picom instead of compton?" n; then
    # install picom instead of compton
    CWD=`pwd`
    PICOM_PATH=$APP_PATH/../../submodules/picom
    if [[ -d $PICOM_PATH ]]; then
      cd $PICOM_PATH && git checkout --force v12.5
    else
      git clone --branch v12.5 --single-branch https://github.com/yshui/picom.git $PICOM_PATH
    fi
    sudo apt-get -y install libconfig-dev libdbus-1-dev libegl-dev libev-dev libgl-dev libepoxy-dev libpcre2-dev libpixman-1-dev libx11-xcb-dev libxcb1-dev libxcb-composite0-dev libxcb-damage0-dev libxcb-glx0-dev libxcb-image0-dev libxcb-present-dev libxcb-randr0-dev libxcb-render0-dev libxcb-render-util0-dev libxcb-shape0-dev libxcb-util-dev libxcb-xfixes0-dev meson ninja-build uthash-dev
    cd $PICOM_PATH
    meson setup --buildtype=release build
    ninja -C build && sudo ninja -C build install
    if [[ $? == 0 ]]; then
      echo "[SUCCESS]: Picom was installed"
    else
      echo "[ERROR]: Picom was not installed"
    fi
    cd $CWD
  else
    sudo apt-get -y install compton
  fi

  $APP_PATH/make_launchers.sh $APP_PATH/../../scripts

  if [ ! -e ~/.config/rofi ]; then
    mkdir -p ~/.config/rofi
  fi

  # disable nautilus
  # gsettings set org.gnome.desktop.background show-desktop-icons false

  # compile and install "light" for brightness control
  cd $APP_PATH/../../submodules/light
  ./autogen.sh
  ./configure --with-udev
  make
  sudo make install
  git clean -fd
  cd $APP_PATH

  # install xkb layout state
  cd $APP_PATH/../../submodules/xkblayout-state/
  make
  sudo ln -sf $APP_PATH/../../submodules/xkblayout-state/xkblayout-state /usr/bin/xkblayout-state
  cd $APP_PATH

fi
