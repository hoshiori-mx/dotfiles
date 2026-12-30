-- UI & quality of life:
--   snacks.nvim -> file finder, live grep, file explorer, rainbow indent guides
--   which-key   -> shows available keybindings when you pause on a prefix
--   mini.*      -> auto-close brackets, surround (cs"' etc), comment toggle (gcc)
--   lualine     -> statusline, colored from the wallpaper palette
return {
  {
    'folke/snacks.nvim',
    lazy = false,
    priority = 900,
    opts = {
      picker = { enabled = true },
      explorer = { enabled = true },
      indent = { enabled = true }, -- the rainbow indent guides from stellar-vim
      dashboard = {
        enabled = true, -- logo screen when nvim starts with no file
        preset = {
          header = require('logos.stellarvim').logo, -- stellar-vim's logo
        },
      },
    },
    keys = {
      { '<leader>ff', function() Snacks.picker.files() end, desc = 'Find files' },
      { '<leader>fg', function() Snacks.picker.grep() end, desc = 'Search in files (grep)' },
      { '<leader>fb', function() Snacks.picker.buffers() end, desc = 'Buffers' },
      { '<leader>fh', function() Snacks.picker.help() end, desc = 'Help pages' },
      { '<leader>fr', function() Snacks.picker.recent() end, desc = 'Recent files' },
      { '<leader>e', function() Snacks.explorer() end, desc = 'File explorer' },
    },
  },
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      spec = {
        { '<leader>b', group = 'buffer' },
        { '<leader>c', group = 'code' },
        { '<leader>f', group = 'find' },
        { '<leader>g', group = 'git' },
        { '<leader>h', group = 'git hunk' },
        { 'g', group = 'goto' },
      },
    },
  },
  { 'echasnovski/mini.comment', version = '*', opts = {} },
  { 'echasnovski/mini.pairs', version = '*', opts = {} },
  { 'echasnovski/mini.surround', version = '*', opts = {} },
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    config = function()
      local function setup_lualine()
        require('lualine').setup({
          options = {
            theme = require('noctalia').lualine_theme(),
            globalstatus = true,
          },
        })
      end
      setup_lualine()
      -- re-color the statusline when the wallpaper palette changes
      require('noctalia').on_reload(setup_lualine)
    end,
  },
}
