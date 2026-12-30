--[[
 noctalia colorscheme — follows your OS wallpaper.

 How it works:
   1. Noctalia (your desktop shell) generates a Material Design 3 palette
      from your wallpaper and renders it to ~/.config/noctalia/nvim-palette.lua
      (registered in ~/.config/noctalia/templates.toml).
   2. This module loads that palette (embedded fallback below, in case the
      file doesn't exist yet) and maps MD3 roles -> highlight groups.
   3. It watches the palette file and re-applies colors live whenever
      Noctalia rewrites it — same behavior as kitty's noctalia.conf.

 The syntax mapping mirrors Noctalia's built-in helix theme:
   keyword = primary, string/function = tertiary, constant = secondary,
   type = primary, comment = outline, punctuation = outline, ...

 UI structure mirrors stellar-vim: transparent float backgrounds with
 accent-colored borders, rainbow indent guides.

 To tweak the mapping: edit the tables in M.apply() below.
]]

local M = {}

local palette_path =
  (vim.env.XDG_CONFIG_HOME or ((vim.env.HOME or '~') .. '/.config'))
  .. '/noctalia/nvim-palette.lua'

-- Fallback palette (the current wallpaper's scheme) so nvim looks right
-- even before Noctalia has rendered a palette file.
M.defaults = {
  mode = 'dark',
  primary = '#afc6ff',
  on_primary = '#002d6c',
  primary_container = '#025dcf',
  on_primary_container = '#d4dfff',
  secondary = '#b2c6f8',
  on_secondary = '#1a2f59',
  secondary_container = '#324671',
  on_secondary_container = '#a1b5e6',
  tertiary = '#eeb0ff',
  on_tertiary = '#53006e',
  tertiary_container = '#903ead',
  on_tertiary_container = '#f9d3ff',
  error = '#ffb4ab',
  on_error = '#690005',
  error_container = '#93000a',
  on_error_container = '#ffdad6',
  surface = '#11131a',
  on_surface = '#e1e2ec',
  on_surface_variant = '#c2c6d6',
  surface_container_low = '#191b22',
  surface_container = '#1d1f27',
  surface_container_high = '#272a31',
  surface_container_highest = '#32353c',
  outline = '#565b6b',
  outline_variant = '#424753',
  hover = '#eeb0ff',
  warning = '#e8b06e',
  added = '#92c98d',
  modified = '#a78bda',
}

local function load_palette()
  local ok, palette = pcall(dofile, palette_path)
  if ok and type(palette) == 'table' then
    -- Any key missing from an older palette file falls back to the defaults.
    return setmetatable(palette, { __index = M.defaults })
  end
  return setmetatable({}, { __index = M.defaults })
end

M.palette = load_palette()

-- Linear blend between two hex colors; t = weight of the second color.
local function blend(hex1, hex2, t)
  local function rgb(hex)
    hex = hex:gsub('#', '')
    return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16),
      tonumber(hex:sub(5, 6), 16)
  end
  local r1, g1, b1 = rgb(hex1)
  local r2, g2, b2 = rgb(hex2)
  local function h(v)
    return string.format('%02x', math.floor(v + 0.5))
  end
  return ('#%s%s%s'):format(
    h(r1 + (r2 - r1) * t),
    h(g1 + (g2 - g1) * t),
    h(b1 + (b2 - b1) * t)
  )
end

-- Apply every highlight group from the current palette.
local did_first_clear = false

function M.apply()
  local c = M.palette
  local function set(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  if not did_first_clear then
    vim.cmd('hi clear')
    did_first_clear = true
  end
  vim.g.colors_name = 'noctalia'

  -- ================= editor chrome =================
  set('Normal', { fg = c.on_surface, bg = c.surface })
  set('NormalNC', { fg = c.on_surface, bg = c.surface })
  set('EndOfBuffer', { fg = c.surface_container_highest })
  set('NonText', { fg = c.surface_container_highest })
  set('Whitespace', { fg = c.surface_container_highest })
  set('SpecialKey', { fg = c.outline_variant })
  set('Conceal', { fg = c.outline_variant })
  set('ColorColumn', { bg = blend(c.surface, c.on_surface, 0.06) })
  set('CursorLine', { bg = c.surface_container_low })
  set('CursorLineNr', { fg = c.primary, bold = true })
  set('LineNr', { fg = c.outline_variant })
  set('SignColumn', { bg = c.surface })
  set('Folded', { fg = c.on_surface_variant, bg = c.surface_container })
  set('FoldColumn', { fg = c.outline_variant, bg = c.surface })
  set('MatchParen', { fg = c.on_secondary_container, bg = c.secondary_container, bold = true })
  set('Visual', { bg = blend(c.surface, c.primary, 0.28) })
  set('Search', { fg = c.on_surface, bg = c.surface_container_high })
  set('IncSearch', { fg = c.surface, bg = c.tertiary, bold = true })
  set('CurSearch', { fg = c.surface, bg = c.tertiary, bold = true })
  set('Substitute', { fg = c.surface, bg = c.tertiary })
  set('Directory', { fg = c.secondary })
  set('Title', { fg = c.primary, bold = true })
  set('ErrorMsg', { fg = c.error })
  set('WarningMsg', { fg = c.warning })
  set('Todo', { fg = c.warning, bold = true })

  -- stellar-vim's signature: transparent floats, accent-colored borders
  set('NormalFloat', { bg = 'NONE' })
  set('FloatBorder', { fg = c.tertiary })
  set('FloatTitle', { fg = c.primary, bold = true, bg = 'NONE' })
  set('WinSeparator', { fg = c.surface_container_highest })
  set('WinBar', { bg = 'NONE' })
  set('WinBarNC', { bg = 'NONE' })

  set('StatusLine', { fg = c.on_surface, bg = c.surface_container })
  set('StatusLineNC', { fg = c.outline_variant, bg = c.surface_container_low })
  set('TabLine', { fg = c.outline_variant, bg = c.surface_container_low })
  set('TabLineSel', { fg = c.on_surface, bg = c.surface_container_high })
  set('TabLineFill', { bg = c.surface })

  -- popup menus (completion, pickers, which-key, ...)
  set('Pmenu', { fg = c.on_surface, bg = c.surface_container_high })
  set('PmenuSel', { fg = c.on_primary_container, bg = c.primary_container })
  set('PmenuKind', { fg = c.tertiary })
  set('PmenuMatch', { fg = c.primary, bold = true })
  set('PmenuSbar', { bg = c.surface_container })
  set('PmenuThumb', { bg = c.outline_variant })
  set('WildMenu', { fg = c.on_tertiary_container, bg = c.tertiary_container })

  -- ================= diagnostics / LSP =================
  set('DiagnosticError', { fg = c.error })
  set('DiagnosticWarn', { fg = c.warning })
  set('DiagnosticInfo', { fg = c.secondary })
  set('DiagnosticHint', { fg = c.on_surface_variant })
  set('DiagnosticOk', { fg = c.added })
  set('DiagnosticVirtualTextError', { fg = c.error })
  set('DiagnosticVirtualTextWarn', { fg = c.warning })
  set('DiagnosticVirtualTextInfo', { fg = c.secondary })
  set('DiagnosticVirtualTextHint', { fg = c.on_surface_variant })
  set('DiagnosticSignError', { fg = c.error })
  set('DiagnosticSignWarn', { fg = c.warning })
  set('DiagnosticSignInfo', { fg = c.secondary })
  set('DiagnosticSignHint', { fg = c.on_surface_variant })
  set('LspReferenceText', { bg = c.surface_container_high })
  set('LspReferenceRead', { bg = c.surface_container_high })
  set('LspReferenceWrite', { bg = c.surface_container_high })
  set('LspInlayHint', { fg = c.outline, italic = true })

  -- ================= syntax (tree-sitter) =================
  -- Philosophy copied from Noctalia's built-in helix theme.
  set('@comment', { fg = c.outline, italic = true })
  set('@preproc', { fg = c.primary, bold = true })

  set('@keyword', { fg = c.primary, bold = true })
  set('@keyword.conditional', { fg = c.tertiary, bold = true })
  set('@keyword.return', { fg = c.primary, bold = true })
  set('@keyword.function', { fg = c.primary, bold = true })
  set('@exception', { fg = c.error })

  set('@string', { fg = c.tertiary })
  set('@string.regexp', { fg = c.tertiary_container })
  set('@string.escape', { fg = c.tertiary_container })
  set('@string.special', { fg = c.tertiary })
  set('@character', { fg = c.secondary })

  set('@constant', { fg = c.secondary })
  set('@constant.builtin', { fg = c.secondary, bold = true })
  set('@boolean', { fg = c.secondary })
  set('@number', { fg = c.secondary })
  set('@float', { fg = c.secondary })

  set('@variable', { fg = c.on_surface })
  set('@variable.builtin', { fg = c.secondary })
  set('@variable.parameter', { fg = c.on_surface_variant, italic = true })
  set('@variable.member', { fg = c.primary })
  set('@property', { fg = c.primary })
  set('@field', { fg = c.primary })

  set('@function', { fg = c.tertiary })
  set('@function.call', { fg = c.tertiary })
  set('@function.builtin', { fg = c.tertiary, bold = true })
  set('@function.macro', { fg = c.tertiary })
  set('@method', { fg = c.tertiary })
  set('@method.call', { fg = c.tertiary })
  set('@constructor', { fg = c.tertiary })

  set('@type', { fg = c.primary })
  set('@type.builtin', { fg = c.primary, bold = true })
  set('@type.definition', { fg = c.primary })
  set('@type.qualifier', { fg = c.primary, bold = true })
  set('@namespace', { fg = c.secondary, italic = true })

  set('@markup.heading', { fg = c.primary, bold = true })
  set('@markup.bold', { fg = c.secondary, bold = true })
  set('@markup.italic', { fg = c.secondary, italic = true })
  set('@markup.link.url', { fg = c.secondary, italic = true, underline = true })
  set('@markup.link.label', { fg = c.primary })
  set('@markup.raw', { fg = c.on_surface })
  set('@markup.quote', { fg = c.secondary })
  set('@markup.list', { fg = c.on_surface })

  set('@tag', { fg = c.secondary })
  set('@tag.attribute', { fg = c.tertiary })
  set('@tag.delimiter', { fg = c.outline })

  -- brackets slightly brighter than comments so structure stays readable
  local bracket = blend(c.outline, c.on_surface, 0.3)
  set('@punctuation', { fg = c.outline })
  set('@punctuation.delimiter', { fg = bracket })
  set('@punctuation.bracket', { fg = bracket })
  set('@punctuation.special', { fg = c.outline })

  set('@diff.plus', { fg = c.added })
  set('@diff.minus', { fg = c.error })
  set('@diff.delta', { fg = c.modified })

  -- ================= plugins =================
  -- gitsigns (gutter git markers)
  set('GitSignsAdd', { fg = c.added })
  set('GitSignsChange', { fg = c.modified })
  set('GitSignsDelete', { fg = c.error })
  set('GitSignsUntracked', { fg = c.added })

  -- blink.cmp completion popup (stellar-style: accent borders)
  set('BlinkCmpMenu', { fg = c.on_surface, bg = c.surface_container_high })
  set('BlinkCmpMenuBorder', { fg = c.primary })
  set('BlinkCmpMenuSelection', { fg = c.on_primary_container, bg = c.primary_container })
  set('BlinkCmpDoc', { fg = c.on_surface, bg = c.surface_container })
  set('BlinkCmpDocBorder', { fg = c.tertiary })
  set('BlinkCmpSignatureHelp', { fg = c.on_surface, bg = c.surface_container_high })
  set('BlinkCmpSignatureHelpBorder', { fg = c.primary })
  set('BlinkCmpLabel', { fg = c.on_surface })
  set('BlinkCmpLabelMatch', { fg = c.primary, bold = true })
  set('BlinkCmpLabelDetail', { fg = c.on_surface_variant })
  set('BlinkCmpLabelDescription', { fg = c.on_surface_variant })
  set('BlinkCmpKind', { fg = c.tertiary })
  set('BlinkCmpGhostText', { fg = c.outline })

  -- snacks rainbow indent guides (stellar-vim look)
  local rainbow = {
    c.primary,
    c.warning,
    c.tertiary,
    c.added,
    c.modified,
    c.secondary,
    c.on_surface_variant,
  }
  for i = 1, 7 do
    set('SnacksIndent' .. i, { fg = rainbow[i] })
  end
  set('SnacksIndentInactive', { fg = c.surface_container_highest })

  -- snacks "scope" indicator: the vertical line that marks where the current
  -- function/scope starts and ends. snacks links SnacksIndentScope to the
  -- builtin `Special` group by default, and Special is NOT part of the wallpaper
  -- palette -- so this line stayed stuck at Special's teal (#8cf8f7) no matter
  -- what the wallpaper was. Map it (plus the chunk scope, which inherits from
  -- it) to the wallpaper's primary accent so it follows the wallpaper like
  -- everything else. Want a different look? Swap c.primary for c.tertiary (the
  -- "function" color), or mute it with blend(c.surface, c.primary, 0.5).
  set('SnacksIndentScope', { fg = c.primary })
  set('SnacksIndentChunk', { fg = c.primary })

  -- which-key popup
  set('WhichKeyFloat', { bg = 'NONE' })
  set('WhichKey', { fg = c.primary, bold = true })
  set('WhichKeyGroup', { fg = c.secondary })
  set('WhichKeyDesc', { fg = c.on_surface })
  set('WhichKeySeparator', { fg = c.outline_variant })

  -- neogit (a few; it mostly inherits the groups above)
  set('NeogitBranch', { fg = c.tertiary })
  set('NeogitRemote', { fg = c.secondary })
  set('NeogitDiffAdd', { fg = c.added })
  set('NeogitDiffDelete', { fg = c.error })
  set('NeogitHunkHeader', { fg = c.primary })

  -- snacks dashboard (the logo screen on startup)
  set('SnacksDashboardHeader', { fg = c.primary, bold = true })
  set('SnacksDashboardTitle', { fg = c.primary, bold = true })
  set('SnacksDashboardDesc', { fg = c.on_surface })
  set('SnacksDashboardKey', { fg = c.tertiary, bold = true })
  set('SnacksDashboardIcon', { fg = c.secondary })
  set('SnacksDashboardSpecial', { fg = c.on_surface_variant })
  set('SnacksDashboardFile', { fg = c.on_surface })
  set('SnacksDashboardDir', { fg = c.outline_variant })
  set('SnacksDashboardFooter', { fg = c.outline })
end

-- Public API ---------------------------------------------------------------

M.reload_listeners = {}

-- Register a callback to run whenever the palette changes (e.g. lualine re-theming).
function M.on_reload(fn)
  table.insert(M.reload_listeners, fn)
end

-- Statusline theme built from the same palette (consumed by lualine).
function M.lualine_theme()
  local c = M.palette
  local function bgbg(bg, fg)
    return { bg = bg, fg = fg }
  end
  local function section(mode_color_a, mode_fg_a)
    return {
      a = { bg = mode_color_a, fg = mode_fg_a, gui = 'bold' },
      b = { bg = c.surface_container, fg = c.on_surface },
      c = { bg = c.surface_container, fg = c.on_surface_variant },
    }
  end
  return {
    normal = section(c.primary_container, c.on_primary_container),
    insert = section(c.tertiary_container, c.on_tertiary_container),
    visual = section(c.modified, c.surface),
    replace = section(c.error_container, c.on_error_container),
    command = section(c.primary, c.on_primary),
    terminal = section(c.warning, c.surface),
    inactive = {
      a = bgbg(c.surface_container_low, c.outline_variant),
      b = bgbg(c.surface_container_low, c.outline_variant),
      c = bgbg(c.surface_container_low, c.outline_variant),
    },
  }
end

function M.setup()
  vim.g.colors_name = 'noctalia'
  if M.palette.mode == 'light' then
    vim.o.background = 'light'
  else
    vim.o.background = 'dark'
  end
  M.apply()
  -- Plugins (snacks/which-key/blink) define their own highlight groups when
  -- they load; re-apply right after startup and at VeryLazy so ours win.
  vim.schedule(function()
    M.apply()
  end)
  vim.api.nvim_create_autocmd('User', {
    pattern = 'VeryLazy',
    callback = function()
      M.apply()
    end,
  })
  M.watch()
end

-- Watch the palette file; re-apply live when Noctalia rewrites it.
function M.watch()
  if M._watch then
    return
  end
  local dir = vim.fn.fnamemodify(palette_path, ':h')
  local name = vim.fn.fnamemodify(palette_path, ':t')
  local ok, handle = pcall(vim.uv.new_fs_event)
  if not ok or not handle then
    return
  end
  handle:start(dir, {}, vim.schedule_wrap(function(err, fname)
    if err or fname ~= name then
      return
    end
    if M._debounce then
      pcall(function()
        M._debounce:stop()
      end)
    end
    M._debounce = vim.defer_fn(function()
      M.palette = load_palette()
      M.apply()
      for _, fn in ipairs(M.reload_listeners) do
        pcall(fn)
      end
    end, 300)
  end))
  M._watch = handle
end

return M
