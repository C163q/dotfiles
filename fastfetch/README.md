# Fastfetch configuration

My [Fastfetch](https://github.com/fastfetch-cli/fastfetch) profiles for kitty and Windows Terminal.

## Choose a profile

- kitty: [`config-kitty.jsonc`](./config/config-kitty.jsonc)
- Windows Terminal with WSL: [`config-wsl.jsonc`](./config/config-wsl.jsonc)

Fastfetch looks for `config.jsonc` in its configuration directory. If you linked
this directory during [setup](../README.md#setup), run the following here to
select the kitty profile.

```sh
ln -s config/config-kitty.jsonc config.jsonc
```

Both profiles look for their logo under `~/.config/fastfetch/custom/`. If you use a
different installation path, update `logo.source` in the profile you choose.

## Image logo in Windows Terminal

The WSL profile sets `logo.type` to `raw`, so Fastfetch sends the bundled
[`logo1.sixel`](./custom/logo1.sixel) to Windows Terminal as is. The image is
already encoded as Sixel and needs no conversion at startup.

To use a PNG directly, set `logo.type` to `sixel` and point `logo.source` to
the image. On WSL, this requires a Fastfetch build with ImageMagick support.
See the [Windows Terminal example](https://github.com/fastfetch-cli/fastfetch#windows-terminal)
and the [Sixel logo options](https://github.com/fastfetch-cli/fastfetch/wiki/Logo-options#sixel).

See [Fastfetch discussion #1243](https://github.com/fastfetch-cli/fastfetch/discussions/1243)
for troubleshooting tips.

## Credits

See [`custom/credit.md`](./custom/credit.md) for image credits and links to the original sources.
