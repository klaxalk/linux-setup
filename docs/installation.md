# Installation

## Quick start

Works on Ubuntu 24.04 and 26.04 (same branch).

```bash
mkdir -p ~/git && cd ~/git
sudo apt-get -y install git
git clone https://github.com/klaxalk/linux-setup.git --branch 24.04
cd linux-setup
./install.sh
```

The repo is expected at `~/git/linux-setup`. Other locations work as long as `GIT_PATH` (the parent folder) is set accordingly; `install.sh` sets it from its own location on first run.

**Warning:** the install overwrites existing configs for i3, tmux, nvim, urxvt and others. Back up your dotfiles first.

## What `install.sh` does

In order:

1. `apt-get update`, then initialises all submodules.
2. Installs base packages (build tools, git, tig, cmake, ssh server, xclip, ...).
   Every per-app installer also installs its own build dependencies, so each one works when run on its own.
3. Runs each `appconfig/<app>/install.sh` (list in [architecture.md](architecture.md)). Each one asks `Install <app>? [y/n]` and takes the default after 10 seconds or on Enter. The default is `y`, except for `latex` and `multimedia`. Without a terminal (e.g. piped or in CI) the defaults are used without asking.
4. Removes the "if not running interactively, return" block from `~/.bashrc`, so the setup also loads in non-interactive shells.
5. Appends to `~/.bashrc`, only if not already present:
   - `export GIT_PATH=<parent of repo>`
   - `export PROFILES="COLORSCHEME_DARK"`
   - `source <repo>/appconfig/bash/dotbashrc`
6. Installs `xserver-xorg-input-all`.
7. Disables the `apt-daily` and `apt-daily-upgrade` services and timers.
8. Symlinks `scripts/` to `~/.scripts`.
9. Runs `./deploy_configs.sh` to generate the profile-managed files.

It is safe to rerun. Each append is guarded by a `grep` check, so rerunning after `git pull` installs new dependencies without duplicating lines in `.bashrc`. Rerun it whenever something breaks after an update.

## Flags

| Flag | Effect |
|---|---|
| `--unattended` | answer every prompt with its default (`y`) |
| `--docker` | shallow submodule clone; skip GUI and desktop apps |

The flags are independent; the Docker image passes both. Per-app installers only understand `--unattended`.

## Per-app installers

Every `appconfig/<app>/install.sh` can be run on its own, e.g. after changing one tool:

```bash
./appconfig/nvim/install.sh
./appconfig/i3/install.sh --unattended
```

## Docker image

```bash
docker build . --build-arg UBUNTU_VERSION=24.04 --tag linux-setup:24.04
docker build . --build-arg UBUNTU_VERSION=26.04 --tag linux-setup:26.04
docker run -it linux-setup:26.04
```

The image is based on `ubuntu:$UBUNTU_VERSION` (default `24.04`), copies the local working tree (build context, including `.git` and the checked-out submodules) into `/opt/klaxalk/git/linux-setup` and runs `./install.sh --unattended --docker`. It sets `XDG_CONFIG_HOME=/opt` and `NVIM_APPNAME=nvim-config`. Nothing builds or publishes it automatically.

## After installing

- Open a new terminal (tmux starts automatically if `RUN_TMUX=true`).
- Log out and pick the i3 session at the login screen.
- To change your profiles, edit `PROFILES` in `~/.bashrc` / `~/.zshrc`, then run `./deploy_configs.sh`. See [profiles.md](profiles.md).
