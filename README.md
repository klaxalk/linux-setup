# klaxalk's Linux environment

## Summary

This repo contains settings of klaxalk's Linux work environment.

It could be summarized as follows:
* **Ubuntu 24.04** and **Ubuntu 26.04** (the same branch works on both)
* **i3** tiling window manager with i3blocks status bar, rofi launcher and vim-like controls
  * **i3-layout-manager** for saving and loading window layouts
  * **picom** compositor
* **urxvt** terminal emulator
* **tmux** terminal multiplexer is running all the time
  * **tmuxinator** for automation of tmux sessions
  * vim-compatible key bindings for split switching
* **neovim** is everywhere
  * pluginized for smooth C++ and ROS development
  * **coc.nvim** with **clangd** for completion and code navigation
  * UltiSnips snippets (via coc-ultisnips)
  * **telescope.nvim** for fuzzy finding
  * shared clipboards between neovim, tmux and OS
  * smooth LaTeX development with vimtex and zathura
  * Tim Pope is the king
* **zsh** with oh-my-zsh as the everyday shell (bash is configured as well)
* **ranger** terminal file manager with image previews
* **profile_manager** and **epigen** for switching between machine-specific configurations (profiles within dotfiles)
  * all-in-one configuration, no git branching, no more cherrypicking
  * sharing configs between multiple users
  * sharing configs between different machines
  * seamless switching of colorschemes

## Installation

To clone and install everything, run the following code. **BEWARE**, running this will **OVERWRITE** your current i3, tmux, neovim, urxvt, etc. dotfiles.
```bash
mkdir -p ~/git
cd ~/git
sudo apt-get -y install git
git clone https://github.com/klaxalk/linux-setup.git --branch 24.04
cd linux-setup
./install.sh
```

The installer asks before installing each application (the default is *yes* after 10 s).
Pass `--unattended` to accept all defaults without asking.

**Calling install.sh repeatedly** will not cause accumulation of code in your .bashrc, so feel free to update your configuration by rerunning it.

A test image can be built with Docker from the local working tree: `docker build . --build-arg UBUNTU_VERSION=26.04` (or `24.04`, the default). It runs `./install.sh --unattended --docker`, which skips the graphical applications.

## Documentation

* [wiki](https://github.com/klaxalk/linux-setup/wiki): how to use the setup (keybindings, workflows)
* [docs/](docs/): how the repository works (installation internals, profiles, adding new applications)

# Credits

I thank the following sources for inspiration:

* All guys behind [thoughtbot](https://www.youtube.com/user/ThoughtbotVideo) and namely following presenters:
  * Mike Coutermarsh, https://www.youtube.com/watch?v=_NUO4JEtkDw
  * Chris Toomey, https://www.youtube.com/watch?v=wlR5gYd6um0
  * Aaron Bieber, https://www.youtube.com/watch?v=JWD1Fpdd4Pc
* Nick Nisi, https://www.youtube.com/channel/UCbNhLf99gKKXdXm0aFfQFKw
* Luke Smith, https://www.youtube.com/channel/UC2eYFnH61tmytImy1mTYvhA
* Alex Booker, https://www.youtube.com/watch?v=_kjbj-Ez1vU
* Chris Hunt, https://www.youtube.com/watch?v=9jzWDr24UHQ
* Gaël Ecorchard, https://github.com/galou

# Troubleshooting

It is possible and probable that after you update using `git pull`, something might not work anymore.
This usually happens due to new programs, plugins, and dependencies that might not be satisfied anymore.
I suggest re-running **install.sh**, after each update.

# Disclaimer

This software is distributed under the MIT License (see [LICENSE](LICENSE)) in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
