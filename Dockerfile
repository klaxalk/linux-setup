# Test image: installs linux-setup from the local working tree.
#
#   docker build . --build-arg UBUNTU_VERSION=24.04 --tag linux-setup:24.04
#   docker build . --build-arg UBUNTU_VERSION=26.04 --tag linux-setup:26.04
#
# The build context is this repo (including .git and the checked-out submodules).

ARG UBUNTU_VERSION=24.04
FROM ubuntu:${UBUNTU_VERSION}

ENV XDG_CONFIG_HOME=/opt
ENV NVIM_APPNAME=nvim-config

RUN apt-get update && apt-get -y install sudo

# fixes prompts during apt installations
RUN echo 'debconf debconf/frontend select Noninteractive' | sudo debconf-set-selections
RUN DEBIAN_FRONTEND=noninteractive sudo apt-get -y install keyboard-configuration

RUN sudo apt-get -y update && sudo apt-get -y install software-properties-common git

COPY . /opt/klaxalk/git/linux-setup

# the copied tree is owned by the build user, not root
RUN git config --global --add safe.directory '*'

RUN cd /opt/klaxalk/git/linux-setup && ./install.sh --unattended --docker && rm -rf /var/lib/apt/lists/*

CMD ["bash"]
