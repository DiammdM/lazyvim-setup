return {
  "nvim-mini/mini.surround",
  opts = {
    custom_surroundings = {
      c = {
        output = function()
          return {
            left = "try {\n",
            right = "\n} catch (error) {\n  console.error(error)\n}",
          }
        end,
      },
    },
  },
  config = function(_, opts)
    -- 先应用 opts
    require("mini.surround").setup(opts)

    -- 普通模式：Ctrl+\ => gsa c
    vim.keymap.set("n", "<C-\\>", "gsa c", {
      remap = true,
      desc = "Surround with try/catch",
    })

    -- 可视模式：Ctrl+\ => gsa c
    -- vim.keymap.set("x", "<C-\\>", "gsa c", {
    --   remap = true,
    --   desc = "Surround selection with try/catch",
    -- })
  end,
}
