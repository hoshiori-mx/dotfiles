--[[
 Neovim config — built from scratch for this machine.

 Colors follow the OS wallpaper: Noctalia (the desktop shell) generates a
 Material Design 3 palette and renders it to
 ~/.config/noctalia/nvim-palette.lua; lua/noctalia/ loads it, maps it to
 highlight groups, and live-reloads when the wallpaper changes.

 Plugin choices follow the 2026 consensus (LazyVim-style): lazy.nvim,
 blink.cmp, Mason + nvim-lspconfig, conform + nvim-lint, snacks.nvim,
 which-key, gitsigns + neogit, treesitter, mini.*.

 To understand it, read in this order:
   lua/options.lua -> lua/noctalia/init.lua -> lua/keymaps.lua -> lua/plugins/
]]

require('options')
require('noctalia').setup() -- wallpaper colors + live-reload watcher
require('keymaps')
require('bootstrap')
