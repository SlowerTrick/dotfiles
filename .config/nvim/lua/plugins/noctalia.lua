local transparent_groups = {
  -- Core editor & floats
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "WinBar",
  "WinBarNC",
  "WinSeparator",
  "VertSplit",
  "SignColumn",
  "FoldColumn",
  "LineNr",
  "LineNrAbove",
  "LineNrBelow",
  "EndOfBuffer",
  "TabLine",
  "TabLineFill",
  "MsgArea",
  "ModeMsg",

  -- Completion & popup menus
  "Pmenu",
  "PmenuBorder",
  "PmenuSbar",
  "BlinkCmpMenu",
  "BlinkCmpMenuBorder",
  "BlinkCmpDoc",
  "BlinkCmpDocBorder",
  "BlinkCmpDocSeparator",
  "BlinkCmpSignatureHelp",
  "BlinkCmpSignatureHelpBorder",

  -- Snacks (explorer sidebar, picker, dashboard, notifier)
  "SnacksNormal",
  "SnacksNormalNC",
  "SnacksBorder",
  "SnacksDashboardNormal",
  "SnacksPickerNormal",
  "SnacksPickerBorder",
  "SnacksPickerPreview",
  "SnacksPickerPreviewBorder",
  "SnacksPickerScrollFloat",
  "SnacksPickerScrollFloatBorder",
  "SnacksNotifierNormal",
  "SnacksNotifierBorder",

  -- Which-key (<leader> / space popup)
  "WhichKeyNormal",
  "WhichKeyFloat",
  "WhichKeyBorder",

  -- File trees & sidebars
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeEndOfBuffer",
  "NeoTreeWinSeparator",
  "NeoTreeVertSeparator",
  "NeoTreeFloatBorder",
  "AerialNormal",

  -- Other UI / pickers / diagnostics
  "LazyNormal",
  "LazyBorder",
  "TroubleNormal",
  "TroubleNormalNC",
  "TroubleBorder",
  "TelescopeNormal",
  "TelescopeBorder",
  "TelescopePromptNormal",
  "TelescopePromptBorder",
  "TelescopeResultsNormal",
  "TelescopeResultsBorder",
  "TelescopePreviewNormal",
  "TelescopePreviewBorder",
  "NoiceScrollFloat",
  "DiagnosticFloatingError",
  "DiagnosticFloatingWarn",
  "DiagnosticFloatingInfo",
  "DiagnosticFloatingHint",
  "DiagnosticFloatingOk",
}

local function clear_bg(group)
  local hl = vim.api.nvim_get_hl(0, { name = group, link = true })
  if vim.tbl_isempty(hl) or hl.link then
    return
  end
  hl.bg = nil
  hl.ctermbg = nil
  vim.api.nvim_set_hl(0, group, hl)
end

local function apply_transparency()
  if vim.g.colors_name ~= "noctalia" then
    return
  end
  for _, group in ipairs(transparent_groups) do
    clear_bg(group)
  end
end

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "noctalia",
    },
    init = function()
      local augroup = vim.api.nvim_create_augroup("noctalia_transparency", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = augroup,
        pattern = "noctalia",
        callback = apply_transparency,
      })
      apply_transparency()
    end,
  },
}
