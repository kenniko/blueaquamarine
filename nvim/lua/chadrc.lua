---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "everblush",
  transparency = true,

  hl_override = {
    -- Aksen biru untuk UI
    FloatBorder = { fg = "#67b0e8" },
    WinSeparator = { fg = "#2c4966" },
    LineNr = { fg = "#5a728a" },
    CursorLine = { bg = "#142232" },
    CursorLineNr = { fg = "#67b0e8", bold = true },
    Visual = { bg = "#1c334a" },
    NvimTreeFolderIcon = { fg = "#67b0e8" },
    NvimTreeOpenedFolderName = { fg = "#8ccdf5", bold = true },
    TelescopeBorder = { fg = "#67b0e8" },

    -- Warna kode ala Tokyo Night
    Comment = { fg = "#565f89", italic = true },
    ["@comment"] = { fg = "#565f89", italic = true },

    Keyword = { fg = "#bb9af7" },
    ["@keyword"] = { fg = "#bb9af7" },
    ["@keyword.function"] = { fg = "#bb9af7" },
    ["@keyword.return"] = { fg = "#bb9af7" },
    ["@keyword.modifier"] = { fg = "#bb9af7" },
    Conditional = { fg = "#bb9af7" },
    Repeat = { fg = "#bb9af7" },

    Function = { fg = "#7aa2f7" },
    ["@function"] = { fg = "#7aa2f7" },
    ["@function.call"] = { fg = "#7aa2f7" },
    ["@function.method"] = { fg = "#7aa2f7" },
    ["@function.method.call"] = { fg = "#7aa2f7" },

    String = { fg = "#9ece6a" },
    ["@string"] = { fg = "#9ece6a" },

    Number = { fg = "#ff9e64" },
    ["@number"] = { fg = "#ff9e64" },
    Boolean = { fg = "#ff9e64" },
    ["@boolean"] = { fg = "#ff9e64" },
    Constant = { fg = "#ff9e64" },
    ["@constant"] = { fg = "#ff9e64" },

    Type = { fg = "#2ac3de" },
    ["@type"] = { fg = "#2ac3de" },
    ["@type.builtin"] = { fg = "#2ac3de" },

    Identifier = { fg = "#c0caf5" },
    ["@variable"] = { fg = "#c0caf5" },
    ["@variable.parameter"] = { fg = "#e0af68" },
    ["@property"] = { fg = "#73daca" },
    ["@variable.member"] = { fg = "#73daca" },

    Operator = { fg = "#89ddff" },
    ["@operator"] = { fg = "#89ddff" },
    Delimiter = { fg = "#a9b1d6" },
    ["@punctuation.bracket"] = { fg = "#a9b1d6" },
    ["@punctuation.delimiter"] = { fg = "#a9b1d6" },
  },
}

return M