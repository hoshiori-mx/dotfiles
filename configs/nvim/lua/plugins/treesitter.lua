-- Syntax highlighting via tree-sitter (replaces VS Code's TextMate grammars).
-- Parsers compile locally with gcc/make (already installed).
-- Add languages to ensure_installed as you need them.
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'master', -- the classic, stable API (:TSInstall etc.)
  lazy = false,
  build = ':TSUpdate',
  -- Runs BEFORE lazy.nvim adds the plugin to the runtime path, i.e. before
  -- the plugin's own plugin/nvim-treesitter.lua loads its modules.
  init = function()
    -- COMPAT FIX (nvim 0.13 + frozen `master` branch, March 2026):
    -- master officially supports nvim 0.10/0.11 only. Its
    -- query_predicates.lua registers handlers written for the OLD query API
    -- where match[capture_id] was ONE node; nvim >= 0.12 passes an ARRAY of
    -- nodes per capture, so e.g. markdown code fences crash with
    --   "attempt to call method 'range' (a nil value)".
    -- nvim 0.13's core does NOT ship most of these natively (only set!,
    -- offset!, gsub!, trim! + eq?/match?/contains?/has-ancestor?/...), so we
    -- keep master's module but wrap add_directive/add_predicate: every
    -- handler registered from now on gets a proxy `match` table that
    -- transparently returns the FIRST node for each capture id, making
    -- master's legacy handlers work unchanged on the new API.
    -- Remove when migrating to the `main` branch or a fixed master.
    local query = require('vim.treesitter.query')

    local function adapt(handler)
      return function(match, ...)
        if type(match) ~= 'table' then
          return handler(match, ...)
        end
        return handler(setmetatable({}, {
          __index = function(_, key)
            local value = rawget(match, key)
            if type(value) == 'table' then
              return value[1]
            end
            return value
          end,
        }), ...)
      end
    end

    for _, fname in ipairs({ 'add_directive', 'add_predicate' }) do
      local original = query[fname]
      query[fname] = function(name, handler, opts)
        return original(name, adapt(handler), opts)
      end
    end
  end,
  config = function()
    require('nvim-treesitter.configs').setup({
      ensure_installed = {
        'bash',
        'c',
        'css',
        'diff',
        'html',
        'javascript',
        'json',
        'lua',
        'markdown',
        'markdown_inline',
        'python',
        'toml',
        'tsx',
        'typescript',
        'yaml',
        'vim',
        'vimdoc',
      },
      auto_install = false,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
