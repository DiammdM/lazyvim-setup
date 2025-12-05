return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "BufReadPost",
    opts = {
      suggestion = {
        enabled = true, -- 开启行内灰色提示
        auto_trigger = true, -- 自动触发
        keymap = {
          accept = false, -- 交给 blink / <Tab> 处理
          next = "<M-]>", -- 你也可以改成自己习惯的
          prev = "<M-[>",
        },
      },
      panel = { enabled = false },
      filetypes = {
        markdown = true,
        help = true,
      },
    },
  },
}
