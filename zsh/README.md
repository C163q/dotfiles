# Zsh configuration

I use Oh My Zsh with the Powerlevel10k theme.

## Requirements

Install Zsh and Git. The setup script installs [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
in `~/.local/share/zsh/ohmyzsh` and [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
in its `themes/powerlevel10k` directory. Homebrew and pyenv are optional.

## Setup

Run the [setup script](../setup.sh) from the repository root.

```sh
bash setup.sh
```

The startup files stay in your home directory. The rest of the configuration
goes under `$XDG_CONFIG_HOME`, which defaults to `~/.config`.

| Source | Destination |
| --- | --- |
| [`.zshenv`](./.zshenv) | `~/.zshenv` |
| [`.zshrc`](./.zshrc) | `~/.zshrc` |
| [`config/`](./config/) | `${XDG_CONFIG_HOME}/zsh` |

## Local settings

Git ignores `config/local/`. Create only the files you need.

- Put environment variables that scripts also need in `config/local/env.zsh`.
  [`.zshenv`](./.zshenv) loads it even for commands like `zsh -c 'echo "$EDITOR"'`.
- Put interactive scripts in `config/local/interactive/` and list them in
  `config/local/load_order.zsh`. For example, if a tool needs credentials at
  startup, load them before its settings.

```zsh
typeset -a _load_order=(
    credentials.zsh
    tool-settings.zsh
    tool-completion.zsh
)
```

[`.zshrc`](./.zshrc) loads only the files in `_load_order`, in the order
listed. It skips missing or unreadable files. Use paths relative to
`config/local/interactive/`, including any subdirectories and the `.zsh`
extension. Quote paths that contain spaces.

## Loading order

In interactive shells, `.zshrc` loads the [shared scripts](./config/interactive/)
before your local scripts.

1. `brew.zsh` adds Homebrew to `PATH` and `FPATH` if available.
2. `oh-my-zsh.zsh` sets the theme and cache path, then loads Oh My Zsh to
   initialize completion.
3. `completion.zsh`, `functions.zsh`, and `aliases.zsh` set up the shell.
4. Zsh loads `~/.cargo/env` if present, then `pyenv.zsh`.
5. Zsh reads `config/local/load_order.zsh` if present and loads the listed scripts.

## Cache and history

- Zsh stores completion dumps, compiled copies, and lock files in
  `${XDG_CACHE_HOME:-$HOME/.cache}/zsh/`. Dump names include the hostname and Zsh version.
- Zsh saves command history in `~/.local/share/zsh/.histfile`.
- Edit `~/.p10k.zsh` to customize the prompt. If that file is missing or
  unreadable, Zsh looks for `~/.local/share/zsh/.p10k.zsh`.
