# Yazi configuration

My [Yazi](https://github.com/sxyazi/yazi) configuration with the Dracula flavor,
pane borders, and bookmark shortcuts.

## Setup

Install Yazi and the matching version of its `ya` command-line tool. The
[repository setup](../README.md#setup) links this directory to
`${XDG_CONFIG_HOME:-$HOME/.config}/yazi`.

From the repository root, initialize the `whoosh.yazi` Git submodule.

```sh
git submodule update --init -- yazi/plugins/whoosh.yazi
```

Once the configuration is linked, install Dracula and `full-border.yazi` at
the revisions recorded in [`package.toml`](./package.toml).

```sh
ya pkg install
```

Run `ya pkg upgrade` when you want to update those packages. The
[Yazi setup script](./setup.sh) runs both commands in order.

## Bookmark shortcuts

Press the keys in each sequence one at a time.

| Keys | Action |
| --- | --- |
| `.` then `.` | Open the bookmark menu. |
| `.` then `,` | Search bookmarks with `fzf`. |
| `.` then `A` | Bookmark the current directory. |

Install [`fzf`](https://github.com/junegunn/fzf) to use fuzzy search. See
[`keymap.toml`](./keymap.toml) for the full set of shortcuts and
[`init.lua`](./init.lua) for preset bookmarks and the bookmark storage path.

## Credits

These projects use the MIT License.

- [Dracula flavor](https://github.com/yazi-rs/flavors/tree/main/dracula.yazi)
- [full-border.yazi](https://github.com/yazi-rs/plugins/tree/main/full-border.yazi)
- [whoosh.yazi](https://gitlab.com/WhoSowSee/whoosh.yazi)
