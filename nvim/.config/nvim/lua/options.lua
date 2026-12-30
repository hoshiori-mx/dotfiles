-- Editor settings. Everything here is explained; change what you dislike.

-- Leader key: Space. Press Space and pause anywhere to see what's available
-- (which-key shows the menu). Matches stellar-vim / LazyVim convention.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Line numbers. Relative numbering makes multi-line jumps feel local;
-- prefix a number (e.g. 12j) to jump to an absolute position.
vim.opt.number = true
vim.opt.relativenumber = true

-- Search
vim.opt.ignorecase = true  -- case-insensitive search...
vim.opt.smartcase = true   -- ...unless your query contains uppercase
vim.opt.hlsearch = true    -- keep matches highlighted until cleared
vim.opt.inccommand = 'split' -- live preview while typing :substitute

-- Indentation: 2 spaces (TypeScript/web default).
-- Python overrides to 4 in after/ftplugin/python.lua (PEP 8).
vim.opt.expandtab = true   -- Tab key inserts spaces
vim.opt.shiftwidth = 2     -- indent width for >> and autoindent
vim.opt.tabstop = 2        -- how a Tab character displays
vim.opt.softtabstop = 2    -- Tab/Backspace act like shiftwidth spaces
vim.opt.smartindent = true

-- Don't auto-insert comment leaders when continuing lines with o/O
vim.o.formatoptions = vim.o.formatoptions:gsub('o', '')

-- UI
vim.opt.termguicolors = true  -- truecolor (required for the wallpaper palette)
vim.opt.signcolumn = 'yes'    -- gutter for git/LSP signs, always reserved
vim.opt.cursorline = true     -- highlight the current line
vim.opt.scrolloff = 8         -- keep 8 lines of context above/below cursor
vim.opt.laststatus = 3        -- one global statusline (like VS Code's)
vim.opt.showmode = false      -- lualine shows the mode instead
vim.opt.shortmess:append('I') -- skip the nvim intro screen

-- Splits open right/below, like most people expect
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Undo history persists across sessions
vim.opt.undofile = true

-- Faster gutter updates and completion triggering
vim.opt.updatetime = 250

-- Clipboard integrates with the desktop (wl-clipboard on Wayland), so
-- "+y in nvim copies to the system clipboard, just like VS Code.
vim.opt.clipboard = 'unnamedplus'

-- Mouse works everywhere. (Disable later if you prefer keyboard-only: '')
vim.opt.mouse = 'a'
