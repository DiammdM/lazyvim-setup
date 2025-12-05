-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- return to Dashboard
vim.keymap.set("n", "<leader>hh", function()
  require("snacks").dashboard.open()
end, { desc = "Home (Snacks Dashboard)" })

-- duplicate current line with Cmd + d
vim.keymap.set({ "n" }, "<D-d>", "yyp", { desc = "Duplicate Line" })

-- Move line down (Alt + ↓)
vim.keymap.set("n", "<M-Down>", ":m .+1<CR>==", { desc = "Move Line Down" })

-- Move line up (Alt + ↑)
vim.keymap.set("n", "<M-Up>", ":m .-2<CR>==", { desc = "Move Line Up" })

-- Set Select All
vim.keymap.set("n", "<C-a>", "ggVG", { noremap = true, silent = true })

-- normal + visual 模式 Ctrl + t => gsa c
vim.keymap.set({ "n", "x" }, "<C-t>", "gsac", {
  remap = true,
  desc = "Surround with try/catch",
})

-- normal + edit mode save file
vim.keymap.set({ "n", "i" }, "<D-s>", "<cmd>w<cr>", { desc = "Save file" })

-- debug F5 Run/Continue
vim.keymap.set("n", "<F5>", function()
  require("dap").continue()
end, { desc = "DAP Continue (<leader>dc)" })

-- F9 = Toggle Breakpoint
vim.keymap.set("n", "<D-F9>", function()
  require("dap").toggle_breakpoint()
end, { desc = "DAP Toggle Breakpoint (VSCode F9)" })

-- F11 = Step Into
vim.keymap.set("n", "<D-F11>", function()
  require("dap").step_into()
end, { desc = "DAP Step Into (VSCode F11)" })

-- F10 = Step Over
vim.keymap.set("n", "<D-F10>", function()
  require("dap").step_over()
end, { desc = "DAP Step Into (VSCode F10)" })

--#region revert config
local map = vim.keymap.set

-- 在常见的“边界字符”后面打一个 undo 断点（VSCode 风格）
local puncts = { ".", ",", "!", "?", ";", ":", ")", "]", "}", '"' }

for _, ch in ipairs(puncts) do
  map("i", ch, ch .. "<C-g>u", { desc = "Break undo at " .. ch })
end

-- 空格和回车也断开 undo，模仿 VSCode
map("i", "<Space>", "<Space><C-g>u", { desc = "Break undo at space" })
map("i", "<CR>", "<CR><C-g>u", { desc = "Break undo at Enter" })
--#end revert config
