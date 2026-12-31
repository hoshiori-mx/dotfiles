# dotfiles

My Linux configuration, managed with [dotter](https://github.com/SuperCuber/dotter).

![desktop](assets/desktop.png)

## Contents

| Package    | What it is                                      |
| ---------- | ----------------------------------------------- |
| `nvim`     | Neovim config (lazy.nvim, custom plugins)       |
| `noctalia` | Noctalia desktop shell config, palettes, templates |
| `umbriel`  | Wallpaper & theme engine config                 |
| `luciole`  | Color scheme generator config                   |
| `kitty`    | Kitty terminal config, themes, helper scripts   |
| `starship` | Starship prompt config                          |
| `fish`     | Fish shell config                               |
| `mpv`      | Media player config + audio passthrough script  |
| `fastfetch`| System info display (random wallpaper logos)    |

## Repository layout

| Path | Description |
| ---- | ----------- |
| `.dotter/global.toml` | Package definitions and symlink targets |
| `.dotter/local.toml` | Machine-local package selection (gitignored) |
| `configs/` | All application configs, deployed by dotter |
| `assets/` | README images |

## Install

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` checks for dotter, creates `.dotter/local.toml` from the example,
then runs a dry-run deploy followed by the real one. To deploy only some
packages, edit `.dotter/local.toml` (e.g. `packages = ["nvim", "kitty"]`) and
run `dotter deploy`.

## Notes

- `configs/umbriel/outputs.toml` (monitor layout) and `configs/fish/fish_variables`
  are gitignored — they're auto-generated and machine-specific.
- Some apps rewrite their config files at runtime. Check `git status`
  periodically and commit the changes you want to keep.
- If you move or delete this repo, the symlinks in `~/.config` break until you
  re-run `dotter deploy`.