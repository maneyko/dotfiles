vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

-- require("mini.align").setup({})
require("mini.comment").setup({})
-- Better surround
-- - saiw) - [S]urround [A]dd [I]n [W]ord with )
-- - sd' - [S]urround [D]elete '
-- - sr)'' - [S]urround [R]eplace ) with (

require("mini.surround").setup({
  -- after_surround_cursor_position = "after_left_surrounding",
  after_surround_cursor_position = "left_surrounding",
  -- after_surround_cursor_position = "right_surrounding",
  -- after_surround_cursor_position = "before_right_surrounding",
  -- respect_selection_type = true,
  mappings = {
    add       = "ys",
    delete    = "ds",
    find      = "",
    find_left = "",
    highlight = "",
    replace   = "cs",
  }
})

-- Remap adding surrounding to Visual mode selection
vim.keymap.del("x", "ys")
vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add("visual")<CR>]], { silent = true })
-- Make special mapping for "add surrounding for line"
vim.keymap.set("n", "yss", "ys_", { remap = true })

require("mini.pairs").setup({})

-- Smart space: (|) -> ( | )
MiniPairs.map("i", " ", {
  action        = "open",
  pair          = "  ",
  neigh_pattern = "[%(%[{][%)%]}]",
  register      = { bs = false, cr = false },
})

-- ( | ) -> (|)
vim.keymap.set("i", "<BS>", function()
  local col  = vim.fn.col(".")
  local line = vim.api.nvim_get_current_line()
  if line:sub(col - 2, col + 1):match("^[%(%[{]  [%)%]}]$") then
    return vim.keycode("<BS><Del>")
  end
  return MiniPairs.bs()
end, { expr = true, replace_keycodes = false })

-- Typing the third quote of `` or "" opens a ```|``` block
local function map_triple_quote(quote, neigh_pattern)
  vim.keymap.set("i", quote, function()
    local col  = vim.fn.col(".")
    local line = vim.api.nvim_get_current_line()
    if line:sub(col - 2, col - 1) == quote:rep(2) and line:sub(col, col) ~= quote then
      return vim.keycode(quote:rep(4) .. ("<C-g>U<Left>"):rep(3))
    end
    return MiniPairs.closeopen(quote:rep(2), neigh_pattern)
  end, { buffer = true, expr = true, replace_keycodes = false })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern  = { "markdown", "gitcommit" },
  callback = function()
    vim.keymap.set("i", "'", "'", { buffer = true }) -- Apostrophes, not quotes
    map_triple_quote("`", "^[^\\]")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern  = "python",
  callback = function()
    map_triple_quote('"', "^[^\\]")
    map_triple_quote("'", "^[^%a\\]")
  end,
})
