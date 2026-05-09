-- ============================================
-- Min Dark colorscheme for Neovim
-- Min Dark background (#222222) + Gruvbox syntax colors
-- Best of both worlds: clean neutral bg, warm Gruvbox palette
-- Install: copy to ~/.config/nvim/colors/min-dark.lua
-- ============================================

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end
vim.g.colors_name = "min-dark"
vim.o.background = "dark"
vim.o.termguicolors = true

-- ============================================
-- COLOR PALETTE (exact Min Dark VSCode values)
-- ============================================
local c = {
    -- Base: Min Dark background (#222222) — clean, neutral, Adwaita-friendly
    bg        = "#1d1d20", -- editor background
    bg_side   = "#161618", -- sidebar / statusline background
    bg_float  = "#2a2a2a", -- floating windows, popups
    bg_sel    = "#3c3836", -- selected line / visual — Gruvbox bg1
    bg_hover  = "#504945", -- hover highlight — Gruvbox bg2
    border    = "#3c3836", -- borders, splits — Gruvbox bg1

    -- Foreground: Gruvbox palette — warm, easy on the eyes
    fg        = "#ebdbb2", -- normal text — Gruvbox fg1 (warm white)
    fg_dim    = "#928374", -- comments, line numbers — Gruvbox gray
    fg_dark   = "#504945", -- very dim elements — Gruvbox bg2

    -- Syntax: full Gruvbox color palette
    keyword   = "#fb4934", -- keywords: Gruvbox red (bright)
    string    = "#b8bb26", -- strings: Gruvbox green (bright)
    number    = "#d3869b", -- numbers: Gruvbox purple
    func      = "#fabd2f", -- functions: Gruvbox yellow
    type      = "#8ec07c", -- types/classes: Gruvbox aqua
    param     = "#83a598", -- parameters/variables: Gruvbox blue
    comment   = "#928374", -- comments: Gruvbox gray (italic)
    macro     = "#fe8019", -- macros/decorators: Gruvbox orange
    operator  = "#ebdbb2", -- operators: fg1

    -- UI accents: Gruvbox-flavored
    accent    = "#83a598", -- blue accent (cursor, active) — Gruvbox blue
    warn      = "#fabd2f", -- warnings: Gruvbox yellow
    error     = "#fb4934", -- errors: Gruvbox red
    info      = "#8ec07c", -- info: Gruvbox aqua
    hint      = "#928374", -- hints: Gruvbox gray

    -- Git: Gruvbox git colors
    git_add    = "#b8bb26", -- added: Gruvbox green
    git_change = "#83a598", -- changed: Gruvbox blue
    git_delete = "#fb4934", -- deleted: Gruvbox red
}

-- ============================================
-- HIGHLIGHT HELPER
-- ============================================
local function hi(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

-- ============================================
-- EDITOR UI
-- ============================================
hi("Normal",          { fg = c.fg,      bg = c.bg })
hi("NormalFloat",     { fg = c.fg,      bg = c.bg_float })
hi("NormalNC",        { fg = c.fg_dim,  bg = c.bg })
hi("FloatBorder",     { fg = c.border,  bg = c.bg_float })
hi("ColorColumn",     { bg = c.bg_hover })
hi("Conceal",         { fg = c.fg_dim })
hi("Cursor",          { fg = c.bg,      bg = c.accent })
hi("CursorLine",      { bg = c.bg_sel })
hi("CursorColumn",    { bg = c.bg_sel })
hi("CursorLineNr",    { fg = c.fg,      bold = true })
hi("Directory",       { fg = c.accent })
hi("EndOfBuffer",     { fg = c.bg })
hi("ErrorMsg",        { fg = c.error })
hi("FoldColumn",      { fg = c.fg_dim,  bg = c.bg })
hi("Folded",          { fg = c.fg_dim,  bg = c.bg_sel })
hi("IncSearch",       { fg = c.bg,      bg = c.accent,  bold = true })
hi("Search",          { fg = c.bg,      bg = c.warn })
hi("LineNr",          { fg = c.fg_dark })
hi("MatchParen",      { fg = c.accent,  underline = true })
hi("ModeMsg",         { fg = c.fg })
hi("MoreMsg",         { fg = c.accent })
hi("NonText",         { fg = c.fg_dark })
hi("Pmenu",           { fg = c.fg,      bg = c.bg_float })
hi("PmenuSel",        { fg = c.fg,      bg = c.bg_hover, bold = true })
hi("PmenuSbar",       { bg = c.bg_float })
hi("PmenuThumb",      { bg = c.border })
hi("Question",        { fg = c.accent })
hi("QuickFixLine",    { bg = c.bg_sel })
hi("SignColumn",      { fg = c.fg_dim,  bg = c.bg })
hi("SpecialKey",      { fg = c.fg_dim })
hi("SpellBad",        { undercurl = true, sp = c.error })
hi("SpellCap",        { undercurl = true, sp = c.warn })
hi("SpellRare",       { undercurl = true, sp = c.info })
hi("StatusLine",      { fg = c.fg,      bg = c.bg_side })
hi("StatusLineNC",    { fg = c.fg_dim,  bg = c.bg_side })
hi("Substitute",      { fg = c.bg,      bg = c.error })
hi("TabLine",         { fg = c.fg_dim,  bg = c.bg_side })
hi("TabLineFill",     { bg = c.bg_side })
hi("TabLineSel",      { fg = c.fg,      bg = c.bg,     bold = true })
hi("Title",           { fg = c.fg,      bold = true })
hi("VertSplit",       { fg = c.border,  bg = c.bg })
hi("Visual",          { bg = c.bg_sel })
hi("VisualNOS",       { bg = c.bg_sel })
hi("WarningMsg",      { fg = c.warn })
hi("WildMenu",        { fg = c.bg,      bg = c.accent })
hi("WinSeparator",    { fg = c.border })

-- ============================================
-- SYNTAX
-- ============================================
hi("Comment",         { fg = c.comment,  italic = true })
hi("Constant",        { fg = c.number })
hi("String",          { fg = c.string })
hi("Character",       { fg = c.string })
hi("Number",          { fg = c.number })
hi("Boolean",         { fg = c.keyword })
hi("Float",           { fg = c.number })
hi("Identifier",      { fg = c.fg })
hi("Function",        { fg = c.func })
hi("Statement",       { fg = c.keyword })
hi("Conditional",     { fg = c.keyword })
hi("Repeat",          { fg = c.keyword })
hi("Label",           { fg = c.keyword })
hi("Operator",        { fg = c.operator })
hi("Keyword",         { fg = c.keyword })
hi("Exception",       { fg = c.keyword })
hi("PreProc",         { fg = c.macro })
hi("Include",         { fg = c.keyword })
hi("Define",          { fg = c.macro })
hi("Macro",           { fg = c.macro })
hi("PreCondit",       { fg = c.macro })
hi("Type",            { fg = c.type })
hi("StorageClass",    { fg = c.keyword })
hi("Structure",       { fg = c.type })
hi("Typedef",         { fg = c.type })
hi("Special",         { fg = c.macro })
hi("SpecialChar",     { fg = c.string })
hi("Tag",             { fg = c.accent })
hi("Delimiter",       { fg = c.fg_dim })
hi("SpecialComment",  { fg = c.comment })
hi("Debug",           { fg = c.error })
hi("Underlined",      { underline = true })
hi("Error",           { fg = c.error })
hi("Todo",            { fg = c.warn,    bold = true })

-- ============================================
-- TREESITTER
-- ============================================
hi("@variable",               { fg = c.fg })
hi("@variable.builtin",       { fg = c.param })
hi("@variable.parameter",     { fg = c.param })
hi("@variable.member",        { fg = c.param })
hi("@constant",               { fg = c.number })
hi("@constant.builtin",       { fg = c.keyword })
hi("@string",                 { fg = c.string })
hi("@string.escape",          { fg = c.macro })
hi("@character",              { fg = c.string })
hi("@number",                 { fg = c.number })
hi("@float",                  { fg = c.number })
hi("@boolean",                { fg = c.keyword })
hi("@function",               { fg = c.func })
hi("@function.builtin",       { fg = c.func })
hi("@function.call",          { fg = c.func })
hi("@function.method",        { fg = c.func })
hi("@function.method.call",   { fg = c.func })
hi("@constructor",            { fg = c.type })
hi("@keyword",                { fg = c.keyword })
hi("@keyword.import",         { fg = c.keyword })
hi("@keyword.return",         { fg = c.keyword })
hi("@keyword.operator",       { fg = c.keyword })
hi("@operator",               { fg = c.operator })
hi("@punctuation.delimiter",  { fg = c.fg_dim })
hi("@punctuation.bracket",    { fg = c.fg_dim })
hi("@comment",                { fg = c.comment, italic = true })
hi("@type",                   { fg = c.type })
hi("@type.builtin",           { fg = c.type })
hi("@attribute",              { fg = c.macro })
hi("@namespace",              { fg = c.fg })
hi("@module",                 { fg = c.fg })
hi("@tag",                    { fg = c.keyword })
hi("@tag.attribute",          { fg = c.param })
hi("@tag.delimiter",          { fg = c.fg_dim })
hi("@markup.heading",         { fg = c.fg,  bold = true })
hi("@markup.link",            { fg = c.accent, underline = true })
hi("@markup.raw",             { fg = c.string })

-- ============================================
-- LSP DIAGNOSTICS
-- ============================================
hi("DiagnosticError",            { fg = c.error })
hi("DiagnosticWarn",             { fg = c.warn })
hi("DiagnosticInfo",             { fg = c.info })
hi("DiagnosticHint",             { fg = c.hint })
hi("DiagnosticUnderlineError",   { undercurl = true, sp = c.error })
hi("DiagnosticUnderlineWarn",    { undercurl = true, sp = c.warn })
hi("DiagnosticUnderlineInfo",    { undercurl = true, sp = c.info })
hi("DiagnosticUnderlineHint",    { undercurl = true, sp = c.hint })
hi("DiagnosticVirtualTextError", { fg = c.error, italic = true })
hi("DiagnosticVirtualTextWarn",  { fg = c.warn,  italic = true })
hi("DiagnosticVirtualTextInfo",  { fg = c.info,  italic = true })
hi("DiagnosticVirtualTextHint",  { fg = c.hint,  italic = true })

-- ============================================
-- GIT (gitsigns)
-- ============================================
hi("GitSignsAdd",    { fg = c.git_add })
hi("GitSignsChange", { fg = c.git_change })
hi("GitSignsDelete", { fg = c.git_delete })

-- ============================================
-- TELESCOPE
-- ============================================
hi("TelescopeNormal",         { fg = c.fg,     bg = c.bg_float })
hi("TelescopeBorder",         { fg = c.border, bg = c.bg_float })
hi("TelescopeSelection",      { bg = c.bg_sel, bold = true })
hi("TelescopeMatching",       { fg = c.accent, bold = true })
hi("TelescopePromptPrefix",   { fg = c.accent })

-- ============================================
-- NVIM-TREE
-- ============================================
hi("NvimTreeNormal",          { fg = c.fg,     bg = c.bg_side })
hi("NvimTreeFolderName",      { fg = c.fg })
hi("NvimTreeOpenedFolderName",{ fg = c.accent })
hi("NvimTreeFolderIcon",      { fg = c.accent })
hi("NvimTreeRootFolder",      { fg = c.fg_dim })
hi("NvimTreeGitDirty",        { fg = c.warn })
hi("NvimTreeGitNew",          { fg = c.git_add })
hi("NvimTreeIndentMarker",    { fg = c.fg_dark })
hi("NvimTreeWinSeparator",    { fg = c.border, bg = c.bg_side })
