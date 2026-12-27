-- cyberpunk-clean v0.1 (rascunho) — colorscheme do projeto
-- Fundo transparente: o blur do Hyprland/kitty manda.
vim.cmd("highlight clear")
vim.g.colors_name = "cyberpunk-clean"
vim.o.background = "dark"

local c = {
  bg = "NONE", fg = "#e6e6e6", dim = "#8a8fa3", line = "#15151f",
  yellow = "#fcee0a", cyan = "#00f0ff", magenta = "#ff003c",
  pink = "#ff2e88", green = "#00f0a8", orange = "#ff9e00",
}
local function hi(group, opts) vim.api.nvim_set_hl(0, group, opts) end

hi("Normal",      { fg = c.fg, bg = c.bg })
hi("NormalFloat", { fg = c.fg, bg = "#101018" })
hi("FloatBorder", { fg = c.yellow, bg = "#101018" })
hi("CursorLine",  { bg = c.line })
hi("LineNr",      { fg = "#3a3f52" })
hi("CursorLineNr",{ fg = c.yellow, bold = true })
hi("Visual",      { fg = "#0a0a0f", bg = c.yellow })
hi("Search",      { fg = "#0a0a0f", bg = c.cyan })
hi("Cursor",      { fg = "#0a0a0f", bg = c.yellow })
hi("StatusLine",  { fg = c.fg, bg = "#101018" })
hi("Pmenu",       { fg = c.fg, bg = "#101018" })
hi("PmenuSel",    { fg = "#0a0a0f", bg = c.yellow, bold = true })

-- Sintaxe
hi("Comment",     { fg = c.dim, italic = true })
hi("Keyword",     { fg = c.magenta, bold = true })
hi("Statement",   { fg = c.magenta })
hi("Function",    { fg = c.cyan })
hi("String",      { fg = c.green })
hi("Number",      { fg = c.orange })
hi("Constant",    { fg = c.orange })
hi("Type",        { fg = c.yellow })
hi("Identifier",  { fg = c.fg })
hi("Operator",    { fg = c.pink })
hi("PreProc",     { fg = c.cyan })
hi("Special",     { fg = c.pink })
hi("Todo",        { fg = "#0a0a0f", bg = c.yellow, bold = true })

-- Diagnosticos e git
hi("DiagnosticError", { fg = c.magenta })
hi("DiagnosticWarn",  { fg = c.yellow })
hi("DiagnosticInfo",  { fg = c.cyan })
hi("DiffAdd",    { fg = c.green })
hi("DiffChange", { fg = c.yellow })
hi("DiffDelete", { fg = c.magenta })
