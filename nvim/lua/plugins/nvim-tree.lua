vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-tree.lua', name = 'nvim-tree' },
})

require('nvim-tree').setup({
  disable_netrw = false,
  hijack_netrw = false,
})

vim.keymap.set('n', '<leader>e', function() vim.cmd.NvimTreeFindFileToggle() end, { desc = "NvimTreeFindFileToggle" })
