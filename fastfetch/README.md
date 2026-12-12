# Fastfetch configuration

My [Fastfetch](https://github.com/fastfetch-cli/fastfetch) profiles for kitty and Windows Terminal.

## Choose a profile

- kitty: [`config-kitty.jsonc`](./config/config-kitty.jsonc)
- Windows Terminal with WSL: [`config-wsl.jsonc`](./config/config-wsl.jsonc)

After [setup](../README.md#setup), link `config.jsonc` to the profile you want.
For kitty, run this command from the repository's `fastfetch/` directory.

```sh
ln -s config/config-kitty.jsonc config.jsonc
```

For WSL, use `config/config-wsl.jsonc` in the same command. Both profiles
look for the logo in `~/.config/fastfetch/custom/`. If you keep the images
elsewhere, update `logo.source`.

## Image logo in Windows Terminal

The WSL profile uses `logo.type = "raw"` to send [`logo1.sixel`](./custom/logo1.sixel)
straight to Windows Terminal. The image is already in Sixel format, so
Fastfetch skips the conversion at startup.

To use a PNG directly, set `logo.type` to `sixel` and point `logo.source` to
the image. On WSL, this requires a Fastfetch build with ImageMagick support.
See the [Windows Terminal example](https://github.com/fastfetch-cli/fastfetch#windows-terminal)
and the [Sixel logo options](https://github.com/fastfetch-cli/fastfetch/wiki/Logo-options#sixel).

See [Fastfetch discussion #1243](https://github.com/fastfetch-cli/fastfetch/discussions/1243)
for troubleshooting tips.

## Credits

[Artists and original artwork](./custom/credit.md)
