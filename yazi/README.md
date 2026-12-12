# Yazi configuration

My [Yazi](https://github.com/sxyazi/yazi) configuration with the Dracula flavor,
pane borders, and bookmark shortcuts.

## Setup

Install Yazi and the matching version of `ya`. The
[setup script](../setup.sh) links this directory to
`${XDG_CONFIG_HOME:-$HOME/.config}/yazi`.

From the repository root, initialize the `whoosh.yazi` Git submodule.

```sh
git submodule update --init -- yazi/plugins/whoosh.yazi
```

Next, install the versions of Dracula and `full-border.yazi` listed in
[`package.toml`](./package.toml).

```sh
ya pkg install
```

To update both packages, run `ya pkg upgrade`. [`yazi/setup.sh`](./setup.sh)
runs `install` and then `upgrade`.

## Bookmark shortcuts

Press `.` followed by a second key.

| Second key | Action |
| --- | --- |
| `.` | Open the bookmark menu. |
| `,` | Search bookmarks with [`fzf`](https://github.com/junegunn/fzf) (requires a separate install). |
| `a` | Bookmark the highlighted file or directory. |
| `A` | Bookmark the current directory. |

[`keymap.toml`](./keymap.toml) lists all bookmark shortcuts.
[`init.lua`](./init.lua) defines the preset bookmarks and where Yazi saves yours.

## Credits

These projects use the MIT License.

- [Dracula flavor](https://github.com/yazi-rs/flavors/tree/main/dracula.yazi)
- [full-border.yazi](https://github.com/yazi-rs/plugins/tree/main/full-border.yazi)
- [whoosh.yazi](https://gitlab.com/WhoSowSee/whoosh.yazi)
