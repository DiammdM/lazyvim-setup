return {
  {
    -- 主题仓库
    "sainnhe/everforest",
    -- 主题一般要最先加载
    priority = 1000,
    -- 不要懒加载，启动时立刻生效
    lazy = false,
    config = function()
      -- ===== Everforest 主题选项 =====
      -- 背景强度: 'soft' | 'medium' | 'hard'
      vim.g.everforest_background = "soft"

      -- 是否启用斜体
      vim.g.everforest_enable_italic = true

      -- LSP/诊断信息高亮（可选）
      vim.g.everforest_diagnostic_text_highlight = true
      vim.g.everforest_diagnostic_line_highlight = true
      vim.g.everforest_diagnostic_virtual_text = "colored" -- 或 "grey"

      -- 性能优化（建议开）
      vim.g.everforest_better_performance = 1

      -- 真正切换颜色主题
      vim.cmd.colorscheme("everforest")
    end,
  },
}
