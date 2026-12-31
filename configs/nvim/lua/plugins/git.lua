-- gitsigns = git diff markers and blame in the gutter (the GitLens-gutter role).
-- neogit   = a Magit-style git UI that lives entirely inside neovim.
--            Press <leader>gg to open it; ? shows its key menu.
return {
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      on_attach = function(bufnr)
        local gs = require('gitsigns')
        local function map(keys, fn, desc)
          vim.keymap.set('n', keys, fn, { buffer = bufnr, desc = desc })
        end
        map(']c', function()
          gs.nav_hunk('next')
        end, 'Next git change')
        map('[c', function()
          gs.nav_hunk('prev')
        end, 'Previous git change')
        map('<leader>hp', gs.preview_hunk, 'Preview hunk')
        map('<leader>hb', function()
          gs.blame_line({ full = true })
        end, 'Blame line')
        map('<leader>hs', gs.stage_hunk, 'Stage hunk')
        map('<leader>hr', gs.reset_hunk, 'Reset hunk')
      end,
    },
  },
  {
    'NeogitOrg/neogit',
    dependencies = { 'nvim-lua/plenary.nvim' },
    cmd = 'Neogit',
    keys = {
      { '<leader>gg', '<cmd>Neogit<CR>', desc = 'Git (Neogit)' },
    },
    opts = {},
  },
}
