-- conform.nvim runs formatters on save (the "Prettier extension" role).
-- nvim-lint runs linters in the background (the "ESLint extension" role).
-- Their binaries (prettier, ruff, shfmt, stylua, shellcheck) are installed
-- via Mason: open :Mason, search, Install.

return {
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    keys = {
      {
        '<leader>F',
        function()
          require('conform').format({ async = true, lsp_fallback = true })
        end,
        desc = 'Format buffer',
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'ruff' },
        sh = { 'shfmt' },
        javascript = { 'prettier' },
        typescript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescriptreact = { 'prettier' },
        json = { 'prettier' },
        jsonc = { 'prettier' },
        css = { 'prettier' },
        scss = { 'prettier' },
        html = { 'prettier' },
        yaml = { 'prettier' },
        markdown = { 'prettier' },
      },
      format_on_save = { timeout_ms = 2500, lsp_fallback = true },
    },
  },
  {
    'mfussenegger/nvim-lint',
    lazy = false,
    config = function()
      require('lint').linters_by_ft = {
        python = { 'ruff' },
        sh = { 'shellcheck' },
      }
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        callback = function()
          pcall(function()
            require('lint').try_lint()
          end)
        end,
      })
    end,
  },
}
