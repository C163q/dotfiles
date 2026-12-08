# kitty keyboard shortcuts

These shortcuts use [`kitty.conf`](./kitty.conf) and kitty's built-in bindings.
`KittyMod` is `Alt+Shift`, so `KittyMod+w` means `Alt+Shift+W`.

## Clipboard and scrollback

| Shortcut | Action |
| --- | --- |
| `Ctrl+C` | Copy the selection. If nothing is selected, send `Ctrl+C` to the running program. |
| `Ctrl+V` | Paste from the clipboard. |
| `KittyMod+b` | Open the scrollback in a pager. |

## Windows

In kitty, a *window* is a terminal pane within a tab. An *OS window* is the
top-level container that holds one or more tabs.

| Shortcut | Action |
| --- | --- |
| `KittyMod+w` | Split the active pane and open a new pane in the same working directory. |
| `KittyMod+;` | Split the active pane into panes stacked vertically. |
| `KittyMod+'` | Split the active pane into panes arranged side by side. |
| `KittyMod+n` | Open a new OS window. |
| `KittyMod+d` | Close the active pane. |
| `KittyMod+]` | Focus the next pane. |
| `KittyMod+[` | Focus the previous pane. |
| `KittyMod+l` | Move the active pane forward in the layout. |
| `KittyMod+h` | Move the active pane backward in the layout. |
| `KittyMod+r` | Enter pane resize mode. |

## Tabs

| Shortcut | Action |
| --- | --- |
| `KittyMod+t` | Open a new tab in the active pane's working directory. |
| `KittyMod+y` | Open a new tab in the default working directory. |
| `KittyMod+q` | Close the active tab. |
| `KittyMod+Right` | Switch to the next tab. |
| `KittyMod+Left` | Switch to the previous tab. |
| `KittyMod+.` | Move the active tab forward. |
| `KittyMod+,` | Move the active tab backward. |
| `KittyMod+Ctrl+t` | Set the active tab's title. |

## Layouts

`KittyMod+f` cycles through enabled layouts when more than one is available.
This configuration enables only the [Splits layout](https://sw.kovidgoyal.net/kitty/layouts/#the-splits-layout).

## Font size

These shortcuts change the font size in all kitty OS windows.

| Shortcut | Action |
| --- | --- |
| `KittyMod+=` | Increase the font size. |
| `KittyMod+-` | Decrease the font size. |
| `KittyMod+Backspace` | Reset the font size. |

## Links, display, and configuration

| Shortcut | Action |
| --- | --- |
| `KittyMod+e` | Show keyboard hints for visible URLs and open the URL you choose. |
| `KittyMod+F1` | Open the kitty documentation. |
| `KittyMod+F11` | Toggle fullscreen. |
| `KittyMod+F10` | Toggle maximization. |
| `KittyMod+F2` | Open the configuration file in an editor. |
| `KittyMod+Delete` | Reset the terminal in the active pane. |
| `KittyMod+F5` | Reload the configuration. |
| `KittyMod+F6` | Show configuration diagnostics. |
