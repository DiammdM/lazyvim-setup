-- ~/.config/nvim/lua/plugins/transparent.lua

return {
  "xiyaowong/transparent.nvim",
  lazy = false, -- 确保启动就加载
  priority = 1000, -- 比主题更早
  config = function()
    local transparent = require("transparent")

    transparent.setup({
      groups = { -- 基础透明组
        "Normal",
        "NormalNC",
        "NormalFloat",
        "SignColumn",
        "LineNr",
        "CursorLineNr",
        "Folded",
        "NonText",
        "SpecialKey",
        "VertSplit",
        "EndOfBuffer",
        "MsgArea",
        "WinBar",
        "WinBarNC", -- 新增 WinBar
      },

      extra_groups = {
        ----------------------------------------------------------------------
        -- 🌲 LazyVim: Neo-tree 文件树透明
        ----------------------------------------------------------------------
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeFloatNormal",

        ----------------------------------------------------------------------
        -- 🧊 Bufferline 顶部标签栏透明
        ----------------------------------------------------------------------
        "BufferLineFill",
        "BufferLineBackground",
        "BufferLineBufferSelected",
        "BufferLineBufferVisible",
        "BufferLineTab",
        "BufferLineTabSelected",
        "BufferLineSeparator",
        "BufferLineSeparatorSelected",

        "TabLine",
        "TabLineFill",
        "TabLineSel", -- vim 原生 tabline

        ----------------------------------------------------------------------
        -- 💡 Lualine 底部状态栏透明
        ----------------------------------------------------------------------
        "StatusLine",
        "StatusLineNC",
        "LualineNormal",
        "LualineInsert",
        "LualineVisual",
        "LualineReplace",
        "LualineCommand",
        "LualineInactive",

        ----------------------------------------------------------------------
        -- 🔍 Telescope 浮窗透明（可选）
        ----------------------------------------------------------------------
        "TelescopeNormal",
        "TelescopeBorder",
        "TelescopePromptNormal",
        "TelescopePromptBorder",
        "TelescopeResultsNormal",
        "TelescopePreviewNormal",
      },

      exclude_groups = {}, -- 不透明的组放这里（一般不需要）
    })

    -- 以命令方式开启透明（插件没有 transparent.enable API）
    vim.cmd("TransparentEnable")
  end,
}
