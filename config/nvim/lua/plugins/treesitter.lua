vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  -- Dependencies
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/JoosepAlviste/nvim-ts-context-commentstring",
})

require("nvim-treesitter").setup({})
