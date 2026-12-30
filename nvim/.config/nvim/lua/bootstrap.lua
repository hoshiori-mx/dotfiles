-- Bootstrap lazy.nvim (the plugin manager), then load lua/plugins/*.
-- (Named bootstrap.lua on purpose: a file called lua/lazy.lua would collide
-- with the lazy.nvim module name and cause a require loop.)
--
-- Every file in lua/plugins/ returns a plugin spec; lazy.nvim installs them
-- on first launch and lazy-loads them by event/keypress afterwards.
-- Run :Lazy to see plugin status and updates.

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  spec = {
    { import = 'plugins' },
  },
})
