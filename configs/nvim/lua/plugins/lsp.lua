-- LSP = VS Code's "language extensions."
--   mason.nvim      installs language server binaries (the "extension marketplace": :Mason)
--   nvim-lspconfig  provides per-server definitions (how to talk to each server)
--   vim.lsp.enable  (built into nvim >= 0.11) turns servers on per filetype
--
-- To add a language later: install it via :Mason, then add its name below.

-- Make Mason-managed binaries available (LSP servers, formatters, linters)
vim.env.PATH = vim.fn.stdpath('data') .. '/mason/bin:' .. vim.env.PATH

-- Completion capabilities: blink.cmp (see completion.lua) upgrades these
-- after it loads; plain LSP defaults are the fallback in the meantime.
local ok_blink, blink = pcall(require, 'blink.cmp')
vim.lsp.config('*', {
  capabilities = ok_blink and blink.get_lsp_capabilities()
    or vim.lsp.protocol.make_client_capabilities(),
})

-- Diagnostics styling (inline messages like VS Code, sorted by severity)
vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { spacing = 2 },
  float = { border = 'rounded' },
})

-- Servers to activate (binaries installed via Mason; see :Mason)
vim.lsp.enable({
  'vtsls', -- TypeScript / JavaScript
  'basedpyright', -- Python
  'bashls', -- shell scripts
  'lua_ls', -- Lua (including this config itself)
  'taplo', -- TOML
  'yamlls', -- YAML
})

-- Once blink.cmp has loaded, give every server its completion capabilities
vim.api.nvim_create_autocmd('User', {
  pattern = 'VeryLazy',
  callback = function()
    local ok, b = pcall(require, 'blink.cmp')
    if ok then
      vim.lsp.config('*', { capabilities = b.get_lsp_capabilities() })
    end
  end,
})

-- When a server attaches to a buffer, add navigation keymaps (buffer-local)
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local bufnr = args.buf
    local function map(keys, fn, desc)
      vim.keymap.set('n', keys, fn, { buffer = bufnr, desc = desc })
    end

    -- Prefer snacks.nvim's preview UI for navigation; fall back to builtins
    local function nav(fallback, picker_source)
      return function()
        local ok, snacks = pcall(require, 'snacks')
        if ok and snacks.picker then
          snacks.picker[picker_source]()
        else
          fallback()
        end
      end
    end

    map('gd', nav(vim.lsp.buf.definition, 'lsp_definitions'), 'Goto definition')
    map('gD', vim.lsp.buf.declaration, 'Goto declaration')
    map('gr', nav(vim.lsp.buf.references, 'lsp_references'), 'References')
    map('gI', vim.lsp.buf.implementation, 'Goto implementation')
    map('<leader>D', vim.lsp.buf.type_definition, 'Type definition')
    map('<leader>rn', vim.lsp.buf.rename, 'Rename symbol')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
    -- K (hover docs) and [d / ]d (diagnostics) are built-in.
  end,
})

return {
  {
    'mason-org/mason.nvim',
    cmd = { 'Mason', 'MasonInstall', 'MasonUninstall', 'MasonUpdate', 'MasonLog' },
    opts = {},
  },
  {
    'neovim/nvim-lspconfig',
    lazy = false, -- its runtime files (lsp/*.lua) must exist when servers start
  },
}
