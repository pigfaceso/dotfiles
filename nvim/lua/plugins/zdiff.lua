vim.pack.add(
  { "https://github.com/martindur/zdiff.nvim" }
)

vim.keymap.set("n", "<leader>zd", "<cmd>Zdiff<cr>", { desc = "Zdiff (uncommitted)" })
vim.keymap.set("n", "<leader>zD", "<cmd>Zdiff main<cr>", { desc = "Zdiff (vs main)" })
