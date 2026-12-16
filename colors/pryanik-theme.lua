vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "pryanik-theme"
vim.o.termguicolors = true

local c = {
  bg         = "NONE",
  fg         = "NONE",

  -- Syntax colors
  keyword    = "#FF7084",
  func       = "#F3EC88",
  string     = "#54AF55",
  number     = "#EAEAEA",
  type       = "#548BB9",
  comment    = "#928D8D",
  operator   = "#EAEAEA",
  error      = "#bf1531",
  warn       = "#947531",
  info       = "#3c664e",
  hint       = "#0f5269",

  -- UI & Borders
  border     = "#3b4252",
  pmenu_bg   = "#1e222a",
  pmenu_sel  = "#2e3440",
}

local set = vim.api.nvim_set_hl

local groups = {
  -- Basic UI 
  Normal       = { fg = c.fg, bg = c.bg },
  NormalNC     = { fg = c.fg, bg = c.bg },
  NormalFloat  = { fg = c.fg, bg = c.pmenu_bg },
  FloatBorder  = { fg = c.border, bg = c.pmenu_bg },
  WinSeparator = { fg = c.border, bg = c.bg },
  SignColumn   = { bg = c.bg },
  LineNr       = { fg = c.comment, bg = c.bg },
  CursorLineNr = { fg = c.func, bold = true },
  CursorLine   = { bg = c.pmenu_bg },
  Visual       = { bg = c.pmenu_sel },
  Search       = { fg = c.pmenu_bg, bg = c.func },
  IncSearch    = { fg = c.pmenu_bg, bg = c.keyword },
  StatusLine   = { fg = c.fg, bg = c.pmenu_bg },
  StatusLineNC = { fg = c.comment, bg = c.bg },

  --  
  Pmenu        = { fg = c.fg, bg = c.pmenu_bg },
  PmenuSel     = { fg = c.fg, bg = c.pmenu_sel, bold = true },
  PmenuSbar    = { bg = c.pmenu_bg },
  PmenuThumb   = { bg = c.border },

  -- Syntax 
  Comment      = { fg = c.comment, italic = true },
  Constant     = { fg = c.number },
  String       = { fg = c.string },
  Character    = { fg = c.string },
  Number       = { fg = c.number },
  Boolean      = { fg = c.keyword },
  Float        = { fg = c.number },
  Identifier   = { fg = c.fg },
  Function     = { fg = c.func },
  Statement    = { fg = c.keyword },
  Conditional  = { fg = c.keyword },
  Repeat       = { fg = c.keyword },
  Label        = { fg = c.keyword },
  Operator     = { fg = c.operator },
  Keyword      = { fg = c.keyword },
  Exception    = { fg = c.keyword }, 
  PreProc      = { fg = c.keyword },
  Include      = { fg = c.keyword },
  Define       = { fg = c.keyword },
  Type         = { fg = c.type },
  StorageClass = { fg = c.keyword },
  Structure    = { fg = c.type },
  Special      = { fg = c.func },
  Error        = { fg = c.error, bold = true },
  Todo         = { fg = c.warn, bold = true },

  -- Treesitter
  ["@comment"]               = { link = "Comment" },
  ["@keyword"]               = { fg = c.keyword },
  ["@keyword.function"]      = { fg = c.keyword },
  ["@keyword.return"]        = { fg = c.keyword },
  ["@conditional"]           = { fg = c.keyword },
  ["@repeat"]                = { fg = c.keyword },
  ["@function"]              = { fg = c.func },
  ["@function.builtin"]      = { fg = c.func },
  ["@method"]                = { fg = c.func },
  ["@string"]                = { fg = c.string },
  ["@number"]                = { fg = c.number },
  ["@boolean"]               = { fg = c.keyword },
  ["@type"]                  = { fg = c.type },
  ["@type.builtin"]          = { fg = c.type },
  ["@operator"]              = { fg = c.operator },
  ["@variable"]              = { fg = c.fg },
  ["@variable.builtin"]      = { fg = c.keyword },
  ["@property"]              = { fg = c.fg },
  ["@field"]                 = { fg = c.fg },
  ["@parameter"]             = { fg = c.fg },
  ["@punctuation.bracket"]   = { fg = c.operator },
  ["@punctuation.delimiter"] = { fg = c.operator },

  -- LSP
  DiagnosticError            = { fg = c.error },
  DiagnosticWarn             = { fg = c.warn },
  DiagnosticInfo             = { fg = c.info },
  DiagnosticHint             = { fg = c.hint },
  DiagnosticUnderlineError   = { undercurl = true, sp = c.error },
  DiagnosticUnderlineWarn    = { undercurl = true, sp = c.warn },
  DiagnosticUnderlineInfo    = { undercurl = true, sp = c.info },
  DiagnosticUnderlineHint    = { undercurl = true, sp = c.hint },

  -- Neo-tree Git
  NeoTreeGitAdded            = { fg = "#4bbd60" },
  NeoTreeGitUntracked        = { fg = "#ed2f4f" },
  NeoTreeGitModified         = { fg = "#ed9224" },
}

for group, opts in pairs(groups) do
  set(0, group, opts)
end
