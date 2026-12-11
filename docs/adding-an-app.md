# Adding an application

## 1. Create the folder

```
appconfig/<app>/
├── install.sh
└── <config files>
```

Use the `dot` prefix for files that become hidden dotfiles (`dottmux.conf` -> `~/.tmux.conf`, `dotXresources` -> `~/.Xresources`).

## 2. Write `install.sh`

Start from this template:

```bash
#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Install <app>?" y; then

  sudo apt-get -y install <app>

fi
```

`appconfig/lib.sh` provides:

- `set -e` and the `trap ... ERR` lines that print the failing command;
- `APP_PATH`, the absolute path of the app folder;
- `--unattended` handling: `$unattended` (0/1) and `$subinstall_params` (to pass on to other installers);
- `ask "Question?" y|n`, which returns success for *yes*. It takes the default without asking when unattended or when stdin is not a terminal, and also on Enter or after 10 s. Use `n` as the default for big or optional installs (see `latex`, `multimedia`). Further questions inside the body use `ask` too (see the picom question in `appconfig/i3/install.sh`).

Inside the `if ask` block:

- install packages with `sudo apt-get -y install ...`;
- link configs with `ln -sf $APP_PATH/<file> <target>`, or register them with profile_manager (step 4);
- guard every append to `~/.bashrc` / `~/.zshrc` with a check, so reruns do nothing:

```bash
num=`cat ~/.bashrc | grep "MY_VAR" | wc -l`
if [ "$num" -lt "1" ]; then
  echo "export MY_VAR=value" >> ~/.bashrc
fi
```

Make the script executable (`chmod +x`).

## 3. Call it from the top-level `install.sh`

```bash
# install <APP>
! $docker && bash $APPCONFIG_PATH/<app>/install.sh $subinstall_params
```

Leave out `! $docker &&` only if the app works headless and is wanted in the Docker image. For architecture-specific apps, wrap the call in `if [ "$arch" != "aarch64" ]; then ... fi`.

## 4. Profile-specific config (optional)

If users need different variants of the config, add `EPIGEN_*` tags and register the file in `appconfig/profile_manager/file_list.txt`. See [profiles.md](profiles.md).

## 5. Third-party source (optional)

When the app is built from source, add it as a submodule under `submodules/`:

```bash
git submodule add <url> submodules/<name>
```

Build it from the app's `install.sh` using `$APP_PATH/../../submodules/<name>`.

## 6. Check

```bash
bash -n appconfig/<app>/install.sh
shellcheck appconfig/<app>/install.sh        # if available
./appconfig/<app>/install.sh                 # run twice; the second run should change nothing
```

## Retiring an app

Move its folder to `appconfig/OLD/`, remove its call from `install.sh`, and remove any lines it had in `file_list.txt`.
