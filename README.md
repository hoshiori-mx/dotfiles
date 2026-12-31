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
| `.dotter/local.toml.example` | Template for the machine-local selection |
| `configs/` | All application configs, deployed by dotter |
| `assets/` | README images |

## Install

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` checks for dotter, creates `.dotter/local.toml` from the example,
then runs a dry-run deploy followed by the real one.

To deploy only some packages, edit the top-level `packages` list in
`.dotter/local.toml` (e.g. `packages = ["nvim", "kitty"]`) and run
`dotter deploy`. Note that dotter manages exactly what is listed: deploying a
subset **removes the symlinks of packages not in the list**. To bring them
back, add them to the list and deploy again.

## Notes

- `configs/umbriel/outputs.toml` (monitor layout) and `configs/fish/fish_variables`
  are gitignored — they're auto-generated and machine-specific.
- Some apps rewrite their config files at runtime. Check `git status`
  periodically and commit the changes you want to keep.
- Dotter symlinks individual files. Apps that save atomically (write a temp
  file, then rename it over the target — umbriel does this) can replace a
  symlink with a real file. If that happens: copy any newer content from the
  target back into the repo, delete the stray file, and re-run
  `dotter deploy`.
- If you move or delete this repo, the symlinks in `~/.config` break until you
  re-run `dotter deploy`.
