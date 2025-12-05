-- 统一给 Snacks 的浮窗加边框：包括 lazygit、Snacks.terminal 等
return {
  "folke/snacks.nvim",
  opts = {
    -- lazygit / terminal 浮窗
    terminal = {
      border = "rounded", -- ✅ 终端类浮窗边框：single / double / rounded / solid 等
      backdrop = 100,
    },
    -- 所有 Snacks 使用的 float 视图
    styles = {
      float = {
        border = "rounded", -- ✅ 通用浮窗边框
        backdrop = 100,
        -- 可选：如果你背景透明，可以把遮罩弄透明一点
        -- backdrop = 100,
      },
    },
  },
}
