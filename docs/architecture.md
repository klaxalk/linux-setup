# Architecture

This repo is a single place for the configuration of an Ubuntu desktop, supporting both 24.04 and 26.04 from the same branch: what packages to install, the dotfiles for each tool, and helper scripts. It is shared between several users and machines; per-user and per-machine differences live inside the files as *profiles* (see [profiles.md](profiles.md)), not on separate git branches.

## Directory layout

```
linux-setup/
├── install.sh              # top-level installer (see installation.md)
├── deploy_configs.sh       # profile_manager deploy:  *_git -> generated files
├── backup_configs.sh       # profile_manager backup:  generated files -> *_git
├── backup_and_deploy.sh    # both, in order
├── appconfig/              # one folder per application
│   ├── lib.sh              # shared installer code: error trap, APP_PATH, --unattended, ask()
│   ├── <app>/install.sh    # installs packages and links configs for <app>
│   ├── <app>/...           # the app's config files
│   ├── profile_manager/file_list.txt   # files handled by profile_manager
│   ├── shell/commons.sh_git            # aliases/functions shared by bash and zsh
│   └── OLD/                # retired apps, not run by install.sh
├── scripts/                # helper scripts, symlinked to ~/.scripts
├── submodules/             # third-party tools as git submodules
├── miscellaneous/          # wallpapers, arandr layouts, one-off tools
├── wiki/                   # user-facing how-to pages (mirrors the GitHub wiki)
├── docs/                   # developer documentation (this folder)
├── Dockerfile              # local test image
```

## Applications in `appconfig/`

| Folder | What it sets up | Run by `install.sh` |
|---|---|---|
| `python` | python3 dev packages | always |
| `nvim` | neovim, vim-plug plugins, coc.nvim, UltiSnips snippets, clangd | always |
| `tmux` | tmux, tmuxinator, `RUN_TMUX` switch in `.bashrc` | always |
| `ranger` | ranger file manager config | always |
| `htop-vim` | htop with vim keys (from submodule) | always |
| `gitman` | gitman (via pipx) | always |
| `vim-stream` | `vims` stream editor (from submodule) | always |
| `silver_searcher` | `ag` (apt `silversearcher-ag`), `~/.ignore` | not in Docker |
| `urxvt` | urxvt terminal, `~/.Xresources`, perl extensions | not in Docker |
| `fonts-powerline` | patched powerline fonts | not in Docker |
| `i3` | i3, i3blocks, rofi, picom/compton, status scripts | not in Docker |
| `zsh` | zsh, oh-my-zsh, syntax highlighting, `~/.zshrc` template | not in Docker |
| `vimiv` | vimiv image viewer (GTK), built from the submodule into a venv in `/opt/vimiv` | not in Docker |
| `docker` | Docker engine, buildx and compose (Ubuntu packages), adds the user to the `docker` group | not in Docker |
| `nix` | Nix with flakes enabled (Ubuntu packages), adds the user to the `nix-users` group | not in Docker |
| `grub-customizer`, `pdfpc`, `multimedia`, `zathura`, `latex`, `keyboard` | desktop extras | not in Docker |
| `bash` | `dotbashrc_git`, sourced from `~/.bashrc` | via `install.sh` directly |
| `firefox`, `papis`, `picom`, `clangd` | configs or installers not called from `install.sh` | manual |

## How the shell is wired up

1. `install.sh` appends to `~/.bashrc`: `GIT_PATH`, `PROFILES`, and `source .../appconfig/bash/dotbashrc`.
2. `appconfig/bash/dotbashrc` (generated from `dotbashrc_git`) sets bash-specific things and sources `appconfig/shell/commons.sh`.
3. For zsh, `appconfig/zsh/dotzshrc_template` is copied to `~/.zshrc` once; it exports the same variables and sources `appconfig/zsh/dotzshrc`, which in turn sources `commons.sh`.
4. `commons.sh` holds the aliases and functions used in both shells. It also defines a `git()` wrapper: inside this repo, `git pull`, `git checkout` and `git reset --hard` run profile_manager `backup` before and `deploy` after, and update submodules. That keeps generated files in sync without the user running anything.

Environment variables the setup relies on:

| Variable | Set by | Meaning |
|---|---|---|
| `GIT_PATH` | `install.sh` | parent folder of this repo (normally `~/git`) |
| `PROFILES` | `install.sh` | space-separated active profile names, e.g. `COLORSCHEME_DARK TOMAS` |
| `RUN_TMUX` | `appconfig/tmux/install.sh` | start tmux in every new terminal |

## Submodules

`submodules/` holds pinned upstream projects. `install.sh` runs `git submodule update --init --recursive` (shallow in Docker mode). The important one is `profile_manager` (which bundles `epigen`); others are built or linked by the per-app installers (ranger, i3blocks, i3-layout-manager, vim-plug, vimiv, ...), sometimes only through a symlink (e.g. `appconfig/nvim/dotvim/autoload/plug.vim`). Change a submodule by bumping its commit, not by editing files inside it.

## CI and Docker

There is no CI on this branch (no GitHub Actions workflows). The `Dockerfile` is for building a test image by hand: it takes `--build-arg UBUNTU_VERSION=24.04|26.04`, copies the local working tree and runs `./install.sh --unattended --docker`.

## Ubuntu versions

The same branch supports Ubuntu 24.04 and 26.04. Installers use only package names that exist on both; `appconfig/lib.sh` exports `UBUNTU_VERSION` (e.g. `26.04`) for the rare case where a release needs different handling. Differences that matter on 26.04: no `libpcre3-dev` (so `ag` comes from apt instead of the submodule), Rust coreutils (`uname -i` prints `unknown`), sudo-rs, GCC 15 and CMake 4.
