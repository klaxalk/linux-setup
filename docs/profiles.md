# Profiles (profile_manager and epigen)

Several people and machines share this repo. Instead of keeping a git branch per person, each config file contains every variant, and the variants not in use are commented out. [profile_manager](https://github.com/klaxalk/profile_manager) (in `submodules/profile_manager`, which bundles [epigen](https://github.com/klaxalk/epigen)) comments and uncomments those variants according to the active profiles.

## Active profiles

Set in `~/.bashrc` or `~/.zshrc`:

```bash
export PROFILES="COLORSCHEME_DARK TOMAS"
```

`PROFILES` is used for both additions and deletions. The finer-grained `PROFILES_ADDITIONS`, `PROFILES_DELETIONS` and `PROFILES_BOTH` variables are also honoured (see the profile_manager README).

Profile names in use include `COLORSCHEME_DARK`, `COLORSCHEME_LIGHT`, and per-person names such as `TOMAS`, `MATOUS`, `DANIEL`. Search for `EPIGEN_` to see them all:

```bash
grep -rhoE 'EPIGEN_(ADD|DEL)_(LINE|BLOCK)_[A-Z0-9_]+' appconfig | sed -E 's/EPIGEN_(ADD|DEL)_(LINE|BLOCK)_//' | sort -u
```

## Marking profile-specific code

Tags go in a comment, using the file's own comment syntax.

| Tag | When the profile is active |
|---|---|
| `EPIGEN_ADD_LINE_<NAME>` | this line is uncommented |
| `EPIGEN_DEL_LINE_<NAME>` | this line is commented out |
| `EPIGEN_ADD_BLOCK_<NAME> {` … `}` | the block is uncommented |
| `EPIGEN_DEL_BLOCK_<NAME> {` … `}` | the block is commented out |

Examples from this repo:

```bash
# set -o vi # EPIGEN_ADD_LINE_TOMAS

ZSH_THEME="agnoster" # EPIGEN_DEL_LINE_COLORSCHEME_LIGHT

# EPIGEN_ADD_BLOCK_MATOUS {
# ...lines only for Matous, committed commented out...
# EPIGEN_ADD_BLOCK_MATOUS }
```

Several tags can share a line (`# EPIGEN_DEL_BLOCK_MATOUS EPIGEN_DEL_BLOCK_DANIEL {`). Commit files in their **default** state: `ADD` sections commented, `DEL` sections uncommented.

## `_git` files and generated files

profile_manager reads `appconfig/profile_manager/file_list.txt`. Each line is:

```
<source in repo>, <generated destination>, <comment format>
```

for example

```
$GIT_PATH/linux-setup/appconfig/bash/dotbashrc_git, $GIT_PATH/linux-setup/appconfig/bash/dotbashrc, \#\ %s
$GIT_PATH/linux-setup/appconfig/tmux/dottmux.conf, ~/.tmux.conf, \#\ %s
$GIT_PATH/linux-setup/appconfig/nvim/dotvimrc, ~/.config/nvim/init.vim, \"\ %s
```

- When the destination is inside the repo, the source carries a `_git` suffix (`dotbashrc_git` -> `dotbashrc`) and the destination is in the app folder's `.gitignore`.
- When the destination is in `~`, the source has no suffix and the destination lives outside the repo.

Always edit the source. Edits to the generated file are lost on the next deploy, unless you run a backup first.

## Commands

| Command | Does |
|---|---|
| `./deploy_configs.sh` | source -> destination, applying active profiles |
| `./backup_configs.sh` | destination -> source, resetting to the default state |
| `./backup_and_deploy.sh` | backup then deploy |

Both scripts re-exec themselves in your login shell with its rc file sourced, so `PROFILES` and `GIT_PATH` are set.

The `git()` wrapper in `appconfig/shell/commons.sh_git` runs backup before and deploy after `git pull`, `git checkout` and `git reset --hard` inside this repo, so the usual workflow needs no manual calls.

## Adding a profile-managed file

1. Name the tracked file `<name>_git` if its output stays in the repo.
2. Add a line to `appconfig/profile_manager/file_list.txt` with the right comment format (`\#\ %s`, `\"\ %s`, `\/\/\ %s`, `\!\ %s`, ...).
3. Add the generated filename to the app folder's `.gitignore`.
4. Run `./deploy_configs.sh` and check that `git status` shows no new untracked files.
