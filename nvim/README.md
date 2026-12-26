# Neovim configuration

I use [Neovim](https://github.com/neovim/neovim) with Catppuccin and
[lazy.nvim](./config/lua/config/lazy.lua). The default leader key is Space.

## Requirements

- Neovim 0.12 or later
- Git, Make, a C compiler, `pkg-config`, and `libuv`
- `curl`, `wget`, `unzip`, `tar`, and `gzip`
- [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter)
- Node.js 20 or later and `npm`
- `lua`, `luarocks`, `julia`, and `sqlite3`
- [ripgrep](https://github.com/BurntSushi/ripgrep), `fd`, `jq`, and `lazygit`
- `vectorcode` (install with `uv tool install vectorcode`)
- `xdg-utils` on WSL

### Rust

Install [rust-analyzer](https://rust-analyzer.github.io/book/rust_analyzer_binary.html#rustup)
and `rustfmt` with `rustup`. [rustaceanvim recommends installing rust-analyzer
outside Mason](https://github.com/mrcjkb/rustaceanvim?tab=readme-ov-file#masonnvim-and-nvim-lspconfig).

### Translation

- For offline English-to-Chinese lookup, save the [ECDICT](https://github.com/skywind3000/ECDICT)
  database as `~/Documents/dict/ultimate.db`. If you only use Trans.nvim
  offline, put `[]` in `~/Documents/dict/Trans.json` for an empty list of
  online backends.
- For online translation, install [translate-shell](https://github.com/soimort/translate-shell).
- For pronunciation playback in Trans.nvim (`auto_play`), install `festival` and
  `festvox-kallpc16k` (optional).

### Optional tools

- `pdflatex` and `mmdc` for `snacks.image`
- `chafa` for `snacks.dashboard`
- `pylatexenc` and `ast-grep`
- `gvfs` for `gio trash --list` on Linux. If GIO can't list the trash,
  Neo-tree uses its built-in Freedesktop trash support.

## Setup

[setup.sh](../setup.sh) links [`nvim/config/`](./config/) to
`${XDG_CONFIG_HOME:-$HOME/.config}/nvim`. If you only want the Neovim
configuration, create that symlink yourself.

On first launch, lazy.nvim installs the plugins. Run `:Mason` to install
`cpptools`, `debugpy`, `codelldb`, `stylua`, `isort`, and `black`.

## Configuration

To override the defaults, run this command from the repository root. It copies
the [template](./config/config.example.lua) to `config.local.lua`, which Git ignores.

```sh
cp -n nvim/config/config.example.lua nvim/config/config.local.lua
```

In `config.local.lua`, uncomment the settings you want to change, then restart
Neovim. This example turns off relative line numbers and limits automatic
Tree-sitter parser installation to Lua and Rust.

```lua
return {
    relative_line_number = false,
    treesitter = { languages = { "lua", "rust" } },
}
```

Neovim keeps the defaults for any settings you leave out. Here,
`treesitter.features` keeps its defaults, but `languages` replaces the whole
list. Use `languages = {}` to skip automatic parser installation.

### Where to find settings

| Setting | File or directory |
| --- | --- |
| Shared defaults | [`lua/core/config_defaults.lua`](./config/lua/core/config_defaults.lua) |
| Editor options, keymaps, and commands | [`basic.lua`](./config/lua/core/basic.lua), [`keymap.lua`](./config/lua/core/keymap.lua), [`command.lua`](./config/lua/core/command.lua) |
| Plugin defaults and keymaps | [`lua/plugins/`](./config/lua/plugins/) |
| Plugin helpers and shared LSP setup | [`lua/config/`](./config/lua/config/), [`lua/config/lsp/`](./config/lua/config/lsp/) |
| Language server definitions | [`lsp/`](./config/lsp/) |

## FAQ

### Why can't Neovim find `clip.exe` in WSL?

I had disabled Windows `PATH` imports in WSL, so Neovim couldn't find `clip.exe`.
I fixed it by linking `~/.local/bin/clip.exe` to
`/mnt/c/Windows/System32/clip.exe`. Make sure `~/.local/bin` is on your WSL
`PATH`. See [Neovim #12092](https://github.com/neovim/neovim/issues/12092).

If running a Windows executable gives you an `Exec format error`, see the
[WSL interoperability workarounds](https://github.com/microsoft/WSL/issues/8952#issuecomment-1568212651).

### How do I reopen a file with the right encoding?

Use `:e ++enc=utf-8` to reopen the current file as UTF-8. Replace `utf-8` with
the file's encoding if needed.

If Neovim marks the buffer as read-only, `:set noreadonly` clears the flag.

### How do I set Cargo features per project?

I use [rustaceanvim with codesettings.nvim](https://github.com/mrjones2014/codesettings.nvim#rustaceanvim)
to load [`cargo.features`](https://rust-analyzer.github.io/book/configuration.html#cargo.features)
from `.vscode/settings.json` in the project root.

```json
{
  "rust-analyzer.cargo.features": ["feature_a", "feature_b"]
}
```

Use feature names from `Cargo.toml`, or set `"rust-analyzer.cargo.features"` to
`"all"` to enable every feature. To disable the default features, set
`"rust-analyzer.cargo.noDefaultFeatures"` to `true`.

<details>
<summary>Alternatives for reference</summary>

**Project-local Lua configuration**

Set `vim.o.exrc = true` in your Neovim configuration and put the settings in
`.nvim.lua` at the project root. Neovim asks whether to trust the file before
running it.

```lua
vim.lsp.config('rust_analyzer', {
    settings = {
        ['rust-analyzer'] = {
            cargo = {
                features = { "feature_a", "feature_b" },
            }
        }
    }
})
```

**Custom JSON loader**

The `on_new_config` callback below reads `rust-analyzer.json` from the project
root and merges it into the server settings.

```lua
vim.lsp.config('rust_analyzer', {
    on_new_config = function(new_config, new_root_dir)
        local json_path = new_root_dir .. "/rust-analyzer.json"
        local f = io.open(json_path, "r")
        if f then
            local content = f:read("*a")
            f:close()
            local ok, custom_settings = pcall(vim.json.decode, content)
            if ok then
                new_config.settings = vim.tbl_deep_extend("force", new_config.settings or {}, custom_settings)
            end
        end
    end,
    settings = {
        ["rust-analyzer"] = {
            cargo = { features = {} }   -- default value
        }
    }
})
```

</details>

### Why does Mason fail to install npm packages?

If you use a proxy, check that `HTTPS_PROXY` points to the right port.
In my case, the proxy had moved from `127.0.0.1:7890` to `127.0.0.1:7897`.

See [Mason #1670](https://github.com/mason-org/mason.nvim/issues/1670) and the
[GitHub Community discussion on npm configuration](https://github.com/orgs/community/discussions/169704).

### How do I preview Markdown files in a browser?

Start Neovim in the project root so you can follow relative links between
documents. [live-preview.nvim](https://github.com/brianhuster/live-preview.nvim)
serves files from Neovim's working directory.

Use `:LivePreview start` to preview the current file or `:LivePreview pick` to
choose one with Snacks Picker. Run `:LivePreview close` to stop the server.

## Credits

The [status column](./config/lua/config/snacks/statuscolumn.lua) is adapted from
[snacks.nvim](../README.md#credits). The [Fastfetch README](../fastfetch/README.md#credits)
links to the original artwork.
