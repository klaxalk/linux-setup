#!/bin/bash
# Shared code for appconfig/*/install.sh. Source it as the first thing in an installer:
#
#   source "$(dirname "$0")/../lib.sh" "$@"
#
#   if ask "Install foo?" y; then
#     sudo apt-get -y install foo
#   fi
#
# Provides:
#   APP_PATH           absolute path of the installer's folder
#   unattended         1 when called with --unattended, else 0
#   subinstall_params  "--unattended" when unattended, for calling other installers
#   ask QUESTION y|n   prompt; returns 0 for yes, 1 for no
#   UBUNTU_VERSION     release of the running system, e.g. 24.04 or 26.04 (empty if unknown)

# variables set here are used by the installers that source this file
# shellcheck disable=SC2034,SC2154

set -e

trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'echo "$0: \"${last_command}\" command failed with exit code $?"' ERR

# the folder of the installer that sourced this file
APP_PATH="$(cd "$(dirname "$0")" && pwd)"

unattended=0
subinstall_params=""
for param in "$@"; do
  if [ "$param" = "--unattended" ]; then
    echo "installing in unattended mode"
    unattended=1
    subinstall_params="--unattended"
  fi
done

# the repo supports Ubuntu 24.04 and 26.04; branch on this only when package names differ
UBUNTU_VERSION="$(. /etc/os-release 2>/dev/null && echo "$VERSION_ID")"

ASK_TIMEOUT=10

# ask QUESTION DEFAULT
#   Asks a y/n question and returns 0 (yes) or 1 (no).
#   Takes DEFAULT without asking when unattended or when stdin is not a terminal;
#   also on Enter or after ASK_TIMEOUT seconds without an answer.
ask() {
  local question=$1
  local default=$2
  local resp

  if [ "$unattended" = "1" ] || [ ! -t 0 ]; then
    echo "$question [y/n] -> $default"
    resp=$default
  else
    while true; do
      read -t "$ASK_TIMEOUT" -n 2 -p $'\e[1;32m'"$question [y/n] (default: $default)"$'\e[0m\n' resp || resp=$default
      [ -z "$resp" ] && resp=$default
      case $resp in
        y|Y|n|N) break ;;
        *) echo " What? \"$resp\" is not a correct answer. Try y+Enter." ;;
      esac
    done
  fi

  case $resp in
    y|Y) return 0 ;;
    *) return 1 ;;
  esac
}
