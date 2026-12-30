-- Inline image rendering: draws actual images inside the buffer using kitty's
-- graphics protocol. The markdown integration replaces ![](path) markup with
-- the real image (needs conceallevel=2 — set in after/ftplugin/markdown.lua).
-- Also opens image files (png/jpg/...) as images when you open them directly.
--
-- Prerequisites (all satisfied on this machine):
--   * kitty >= 28 for the graphics protocol — you're on 0.51
--   * ImageMagick on PATH (`magick`) — used via the magick_cli processor,
--     so build = false and no LuaRocks is needed
--   * tree-sitter markdown parser — installed by lua/plugins/treesitter.lua
--
-- Usage:
--   * Open a .md file containing ![alt](some-image.png) -> the image renders
--     in place of the markup. Relative paths resolve next to the .md file;
--     absolute paths and http(s) URLs also work (remote images are downloaded).
--   * Opening a .png/.jpg file directly shows the image instead of gibberish.
return {
  {
    '3rd/image.nvim',
    build = false, -- use the magick_cli processor; skips the LuaRocks build
    opts = {
      backend = 'kitty',
      processor = 'magick_cli',
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = true,
          only_render_image_at_cursor = false,
          filetypes = { 'markdown', 'markdown.mdx' },
        },
      },
      max_height_window_percentage = 50, -- keep images from eating the whole screen
      window_overlap_clear_enabled = true, -- hide images when windows cover them
      editor_only_render_when_focused = true, -- pause rendering when nvim loses focus
      tmux_show_only_in_active_window = true,
      hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
    },
  },
}