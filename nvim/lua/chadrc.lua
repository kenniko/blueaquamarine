-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "gatekeeper",
  transparency = true,

  changed_themes = {
    gatekeeper = {
      base_30 = {
        white = "#d4d4d4",
        red = "#f44747",
        baby_pink = "#d16969",
        pink = "#c586c0",
        green = "#6a9955",
        vibrant_green = "#4ec9b0",
        nord_blue = "#569cd6",
        blue = "#95cdf7",
        yellow = "#dcdcaa",
        sun = "#d7ba7d",
        purple = "#c586c0",
        dark_purple = "#9b6bbd",
        teal = "#4ec9b0",
        cyan = "#9cdcfe",
        folder_bg = "#95cdf7",
      },
    },
  },

  hl_override = {
    Normal = { fg = "#d4d4d4", bg = "NONE" },
    NormalNC = { fg = "#b0b0b0", bg = "NONE" },
    NormalFloat = { fg = "#d4d4d4", bg = "NONE" },
    SignColumn = { bg = "NONE" },
    EndOfBuffer = { bg = "NONE" },
    MsgArea = { fg = "#d4d4d4", bg = "NONE" },
    FloatBorder = { fg = "#95cdf7", bg = "NONE" },
    WinSeparator = { fg = "#2c4966", bg = "NONE" },

    -- Editor & kursor
    LineNr = { fg = "#5a728a", bg = "NONE" },
    CursorLine = { bg = "#142232" },
    CursorLineNr = { fg = "#95cdf7", bold = true, bg = "NONE" },
    Visual = { bg = "#1c334a" },

    -- Sintaksis kode (VS Code Dark+)
    Comment = { fg = "#6a9955", italic = true },
    ["@comment"] = { fg = "#6a9955", italic = true },
    Keyword = { fg = "#569cd6" },
    ["@keyword"] = { fg = "#569cd6" },
    ["@keyword.function"] = { fg = "#569cd6" },
    ["@keyword.return"] = { fg = "#c586c0" },
    Conditional = { fg = "#c586c0" },
    Repeat = { fg = "#c586c0" },
    Function = { fg = "#dcdcaa" },
    ["@function"] = { fg = "#dcdcaa" },
    ["@function.call"] = { fg = "#dcdcaa" },
    String = { fg = "#ce9178" },
    ["@string"] = { fg = "#ce9178" },
    Identifier = { fg = "#9cdcfe" },
    ["@variable"] = { fg = "#9cdcfe" },
    ["@property"] = { fg = "#9cdcfe" },
    Type = { fg = "#4ec9b0" },
    ["@type"] = { fg = "#4ec9b0" },
    Number = { fg = "#b5cea8" },
    ["@number"] = { fg = "#b5cea8" },
    Boolean = { fg = "#569cd6" },
    ["@boolean"] = { fg = "#569cd6" },
    Operator = { fg = "#d4d4d4" },
    Delimiter = { fg = "#8fa8b8" },

    -- Sidebar NvimTree & Telescope
    NvimTreeNormal = { fg = "#d4e2ee", bg = "NONE" },
    NvimTreeNormalNC = { fg = "#d4e2ee", bg = "NONE" },
    NvimTreeFolderIcon = { fg = "#95cdf7" },
    NvimTreeFolderName = { fg = "#d4e2ee" },
    NvimTreeOpenedFolderName = { fg = "#c9e6ff", bold = true },
    TelescopeNormal = { fg = "#d4d4d4", bg = "NONE" },
    TelescopeBorder = { fg = "#95cdf7", bg = "NONE" },
  },
}

return M