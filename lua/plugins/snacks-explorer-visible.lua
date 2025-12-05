return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    opts = opts or {}

    -- Explorer（文件树）的默认设置
    opts.explorer = vim.tbl_deep_extend("force", opts.explorer or {}, {
      hidden = false, -- 默认显示隐藏文件（.xxx）
      ignored = true, -- 默认显示 gitignored 文件
    })

    -- Picker（文件搜索窗口）如果你也想显示隐藏/gitignored，可加：
    opts.picker = vim.tbl_deep_extend("force", opts.picker or {}, {
      hidden = false,
      ignored = true,
    })

    return opts
  end,
}
