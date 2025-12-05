-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- 撤销历史相关（这些选项都是存在的）
opt.undofile = true -- 持久化 undo，重启还能撤
opt.undolevels = 10000 -- 最大撤销步数
opt.undoreload = 10000 -- 重新加载文件时还能保留很多撤销
