# dotfiles

My Linux configuration, managed with [GNU stow](https://www.gnu.org/software/stow/).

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

## Install

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

Or stow individual packages:

```bash
cd ~/dotfiles
stow -t ~ nvim
```

## Notes

- `umbriel/.../outputs.toml` (monitor layout) and `fish/.../fish_variables` are
  gitignored — they're auto-generated and machine-specific.
- Some apps rewrite their config files at runtime. Check `git status`
  periodically and commit the changes you want to keep.
- If you move or delete this repo, the symlinks in `~/.config` break until you
  re-stow.