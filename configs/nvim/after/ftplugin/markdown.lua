-- Markdown-only buffer settings.
--
-- conceallevel = 2 hides markup characters (like the ![](path) syntax and
-- emphasis markers) so rendered output looks clean. Required for image.nvim
-- to replace image markup with the actual image (see lua/plugins/image.lua).
vim.opt_local.conceallevel = 2