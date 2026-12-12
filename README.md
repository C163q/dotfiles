# Dotfiles

My shell, editor, and terminal settings.

## Setup

Run [`setup.sh`](./setup.sh) from the repository root.

```sh
bash setup.sh
```

The script creates the [symlinks](#file-locations) and installs Oh My Zsh and
Powerlevel10k if needed. It skips links that already point to the right place.
If a destination is in use, the script stops before making any changes. Move
the conflicting file, directory, or symlink aside and rerun the script.

- [Neovim](./nvim/README.md) — install developer tools and customize the defaults.
- [Zsh](./zsh/README.md) — set environment variables and load local scripts.
- [Fastfetch](./fastfetch/README.md) — choose a profile for kitty or Windows Terminal.
- [Yazi](./yazi/README.md) — install plugins and set up bookmarks.
- [kitty](./kitty/keymap.md) — look up keyboard shortcuts.

For Vim, run `:PlugInstall`, then run `./install.py` in
`vim/.vim/plugged/youcompleteme/`. The [YouCompleteMe installation guide](https://github.com/ycm-core/YouCompleteMe/wiki/Full-Installation-Guide)
covers language-specific options.

## File locations

For a manual install, point each destination symlink at its source in this
repository. `XDG_CONFIG_HOME` defaults to `~/.config` if unset or empty.

| Source | Destination |
| --- | --- |
| [Neovim configuration](./nvim/config/) | `${XDG_CONFIG_HOME}/nvim` |
| [tmux.conf](./tmux/tmux.conf) | `${XDG_CONFIG_HOME}/tmux/tmux.conf` |
| [.vimrc](./vim/.vimrc) | `~/.vimrc` |
| [.vim](./vim/.vim/) | `~/.vim` |
| [Fastfetch configuration](./fastfetch/) | `${XDG_CONFIG_HOME}/fastfetch` |
| [.zshrc](./zsh/.zshrc) | `~/.zshrc` |
| [.zshenv](./zsh/.zshenv) | `~/.zshenv` |
| [Zsh configuration](./zsh/config/) | `${XDG_CONFIG_HOME}/zsh` |
| [Yazi configuration](./yazi/) | `${XDG_CONFIG_HOME}/yazi` |
| [kitty configuration](./kitty/) | `${XDG_CONFIG_HOME}/kitty` |

## Tests

The tests require Python 3, Git, Bash, and Zsh. Run them from the repository root.

```sh
python3 -B -m unittest discover -s tests -p 'test_*.py' -v
```

The tests run offline in temporary home directories with local Git repositories.

## Credits

I adapted the [Neovim status column](./nvim/config/lua/config/snacks/statuscolumn.lua)
from [snacks.nvim](https://github.com/folke/snacks.nvim) by [folke](https://github.com/folke),
licensed under [Apache 2.0](http://www.apache.org/licenses/LICENSE-2.0).
