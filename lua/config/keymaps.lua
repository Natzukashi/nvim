-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.g.mapleader = " "

local map = vim.keymap.set

-- Stupid shift enter behavior fix
map("n", "<S-CR>", "<CR>", { desc = "Fix ass shift+enter behavior" })

-- code_runner.nvim
map("n", "<leader>rr", ":RunCode<CR>", { desc = "Run code" })
map("n", "<leader>rf", ":RunFile<CR>", { desc = "Run file" })
map("n", "<leader>rft", ":RunFile tab<CR>", { desc = "Run file in tab" })
map("n", "<leader>rp", ":RunProject<CR>", { desc = "Run project" })
map("n", "<leader>rc", ":RunClose<CR>", { desc = "Close runner" })
map("n", "<leader>crf", ":CRFiletype<CR>", { desc = "Edit filetype config" })
map("n", "<leader>crp", ":CRProjects<CR>", { desc = "Edit projects config" })
