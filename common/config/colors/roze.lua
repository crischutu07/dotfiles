vim.opt.background = "dark"
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "roze"

local c = {
  bg = "#291B20",
  bg_unused = "#3C0D2D",
  fg = "#CB185B",
  
  -- Status bar modes
  status_normal = "#F04C80",
  status_insert = "#FFFE94",
  status_visual = "#F663C1",
  status_bg = "#76154C",
  
  -- UI
  bg_light = "#6d1a40",
  gray_dark = "#1a0f12",
  gray = "#2a2225",
  gray_light = "#6d5d63",
  gray_lighter = "#8d7d83",
  
  -- Accents
  red = "#ff4444",
  green = "#2ecc71",
  yellow = "#ffff44",
  blue = "#5588ff",
  cyan = "#00ffff",
  magenta = "#CB185B",
  orange = "#ffaa44",
  purple = "#aa44ff",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_light })
hl("FloatBorder", { fg = c.status_normal, bg = c.bg_light })

hl("Cursor", { bg = c.fg, fg = c.bg })
 hl("CursorLine", { bg = c.bg })
hl("CursorColumn", { bg = c.bg })
hl("CursorLineNr", { fg = c.status_normal, bg = c.bg, bold = true })
hl("LineNr", { fg = c.gray_light, bg = c.bg })
hl("LineNrAbove", { fg = c.gray_light, bg = c.bg })
hl("LineNrBelow", { fg = c.gray_light, bg = c.bg })

hl("SignColumn", { bg = c.gray_dark })
hl("Folded", { fg = c.gray_lighter, bg = c.bg_light })
hl("FoldColumn", { fg = c.gray_light, bg = c.bg })

hl("Visual", { bg = c.bg_unused, fg = c.status_visual })
hl("VisualNOS", { bg = c.bg_unused, fg = c.status_visual })

hl("Search", { bg = c.status_normal, fg = c.bg })
hl("IncSearch", { bg = c.status_visual, fg = c.bg })
hl("Substitute", { bg = c.status_normal, fg = c.bg })

-- Status line modes
hl("StatusLine", { fg = c.bg, bg = c.status_normal, bold = true })
hl("StatusLineNC", { fg = c.gray_light, bg = c.status_bg })
hl("MsgArea", { fg = c.fg, bg = c.bg })
hl("MsgSeparator", { fg = c.status_normal, bg = c.bg })

hl("TabLine", { fg = c.gray_light, bg = c.bg_light })
hl("TabLineFill", { bg = c.bg_light })
hl("TabLineSel", { fg = c.status_normal, bg = c.bg, bold = true })

-- Sidebar
hl("Pmenu", { fg = c.fg, bg = c.bg_light })
hl("PmenuSel", { fg = c.bg, bg = c.status_normal, bold = true })
hl("PmenuSbar", { bg = c.bg_light })
hl("PmenuThumb", { bg = c.status_normal })

hl("NormalSB", { fg = c.gray, bg = c.gray_dark })
hl("ScrollbarThumb", { bg = c.status_normal })

-- Diff
hl("DiffAdd", { fg = c.green, bg = c.bg })
hl("DiffChange", { fg = c.yellow, bg = c.bg })
hl("DiffDelete", { fg = c.red, bg = c.bg })
hl("DiffText", { fg = c.yellow, bg = c.bg_light, bold = true })

-- Syntax highlighting
hl("Comment", { fg = c.gray_light, italic = true })
hl("String", { fg = c.green })
hl("Character", { fg = c.green })
hl("Number", { fg = c.orange })
hl("Boolean", { fg = c.purple })
hl("Float", { fg = c.orange })

hl("Identifier", { fg = "#ff69b4" })
hl("Function", { fg = c.blue })
hl("Statement", { fg = c.status_normal, bold = true })
hl("Conditional", { fg = c.purple })
hl("Repeat", { fg = c.purple })
hl("Label", { fg = c.purple })
hl("Operator", { fg = "#ff1493" })
hl("Keyword", { fg = c.status_normal, bold = true })
hl("Exception", { fg = c.red })

hl("PreProc", { fg = c.yellow })
hl("Include", { fg = c.status_normal })
hl("Define", { fg = c.yellow })
hl("Macro", { fg = c.yellow })
hl("PreCondit", { fg = c.yellow })

hl("Type", { fg = c.blue })
hl("StorageClass", { fg = c.purple })
hl("Structure", { fg = c.blue })
hl("Typedef", { fg = c.blue })

hl("ModeMsg", { fg = c.bg, bg = c.status_insert, bold = true })
hl("Special", { fg = c.magenta })
hl("SpecialChar", { fg = c.cyan })
hl("SpecialComment", { fg = c.gray_lighter, italic = true })
hl("SpecialKey", { fg = c.gray })
hl("Tag", { fg = c.status_normal })
hl("Delimiter", { fg = "#b0a0a6" })

hl("Error", { fg = c.red, bold = true })
hl("ErrorMsg", { fg = c.red, bg = c.bg })
hl("WarningMsg", { fg = c.yellow, bg = c.bg })
hl("MoreMsg", { fg = c.green })
hl("Question", { fg = c.cyan, bold = true })
hl("Todo", { fg = c.orange, bg = c.bg, bold = true })

-- LSP
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.cyan })
hl("DiagnosticOk", { fg = c.green })

hl("DiagnosticVirtualTextError", { fg = c.red, bg = c.bg_light })
hl("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = c.bg_light })
hl("DiagnosticVirtualTextInfo", { fg = c.blue, bg = c.bg_light })
hl("DiagnosticVirtualTextHint", { fg = c.cyan, bg = c.bg_light })
hl("DiagnosticVirtualTextOk", { fg = c.green, bg = c.bg_light })

hl("DiagnosticUnderlineError", { fg = c.red, underline = true })
hl("DiagnosticUnderlineWarn", { fg = c.yellow, underline = true })
hl("DiagnosticUnderlineInfo", { fg = c.blue, underline = true })
hl("DiagnosticUnderlineHint", { fg = c.cyan, underline = true })
hl("DiagnosticUnderlineOk", { fg = c.green, underline = true })

-- Treesitter
hl("@comment", { fg = c.gray_light, italic = true })
hl("@string", { fg = c.green })
hl("@number", { fg = c.orange })
hl("@boolean", { fg = c.purple })
hl("@variable", { fg = "#ff69b4" })
hl("@variable.builtin", { fg = c.purple })
hl("@function", { fg = c.blue })
hl("@function.builtin", { fg = c.blue, italic = true })
hl("@keyword", { fg = c.status_normal, bold = true })
hl("@keyword.function", { fg = c.status_normal, bold = true })
hl("@operator", { fg = "#ff1493" })
hl("@punctuation", { fg = "#b0a0a6" })
hl("@punctuation.bracket", { fg = "#b0a0a6" })
hl("@punctuation.delimiter", { fg = "#b0a0a6" })
hl("@type", { fg = c.blue })
hl("@type.builtin", { fg = c.blue, italic = true })
hl("@namespace", { fg = c.blue })
hl("@attribute", { fg = c.yellow })
hl("@property", { fg = c.fg })

-- Spell
hl("SpellBad", { sp = c.red, undercurl = true })
hl("SpellCap", { sp = c.yellow, undercurl = true })
hl("SpellLocal", { sp = c.cyan, undercurl = true })
hl("SpellRare", { sp = c.purple, undercurl = true })

-- Completion
hl("CompletionSel", { fg = c.bg, bg = c.status_normal, bold = true })
hl("WildMenu", { fg = c.bg, bg = c.status_normal })
