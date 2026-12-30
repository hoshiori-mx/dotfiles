-- Markdown rendering: draws a styled view of .md files right in the buffer —
-- real headings (colored, full-width), bold/italic, lists, task checkboxes,
-- code blocks with a background, tables, blockquotes, and GitHub/Obsidian
-- callouts. This is the "rendered markdown" view; without it Neovim only shows
-- the raw source with tree-sitter colors.
--
-- Prerequisites (already satisfied by this config):
--   * nvim-treesitter with the markdown + markdown_inline parsers
--     (see lua/plugins/treesitter.lua -> ensure_installed).
--   * A Nerd Font in your terminal for the heading/checkbox glyphs. If you see
--     empty boxes instead of icons, install a Nerd Font and set it as your
--     terminal font — the rendering itself still works.
--
-- Optional: add 'nvim-tree/nvim-web-devicons' (or 'nvim-mini/mini.nvim') to
-- `dependencies` to also show a file-type icon above fenced code blocks.
--
-- Usage:
--   * Open any .md file -> it renders automatically (enabled = true by default).
--   * Toggle the current buffer between rendered and raw:  <leader>mt
--     (or the built-in commands :RenderMarkdown toggle / buf_toggle / preview).
return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    ft = { 'markdown', 'markdown.mdx' },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
    keys = {
      {
        '<leader>mt',
        function()
          require('render-markdown').buf_toggle()
        end,
        desc = 'Toggle markdown render (buffer)',
      },
    },
  },
}