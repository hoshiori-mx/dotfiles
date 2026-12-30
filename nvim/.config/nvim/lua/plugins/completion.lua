-- blink.cmp = the autocomplete engine (the "IntelliSense" popup).
-- After setup it also hands its completion capabilities to every LSP server.
return {
  'saghen/blink.cmp',
  version = '1.*',
  lazy = false,
  opts = {
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 150 },
    },
    signature = { enabled = true },
  },
  config = function(_, opts)
    require('blink.cmp').setup(opts)
    -- make sure every LSP server advertises blink's completion capabilities
    vim.lsp.config('*', {
      capabilities = require('blink.cmp').get_lsp_capabilities(),
    })
  end,
}
