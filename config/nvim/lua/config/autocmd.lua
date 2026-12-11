-- Show trailing spaces in normal mode
vim.api.nvim_create_autocmd("InsertLeave", { callback = function() vim.o.list = true end })
-- Do not show trailing spaces in insert mode
vim.api.nvim_create_autocmd("InsertEnter", { callback = function() vim.o.list = false end })

vim.filetype.add({
  extension = {
    jsonl  = "json",
    tf     = "terraform",
    tfvars = "terraform",
  },
})

-- Open diagnostics float on hover
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local config = vim.diagnostic.config()
    if config.signs or config.underline or config.virtual_lines or config.virtual_text then
      vim.diagnostic.open_float(nil, {
        scope        = "cursor",
        focusable    = false,
        close_events = { "CursorMoved", "CursorMovedI", "BufLeave" },
        source       = "always", -- Shows the source of the warning (e.g., lua_ls)
        prefix       = " ",
      })
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern  = "ruby",
  callback = function()
    vim.keymap.set("n", "K", ":tabfind <Plug><cfile><cr>", { buffer = true, silent = true, desc = "Open definition in new tab" })
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  desc     = "cd to the git root of the current file",
  callback = function(ev)
    local root = vim.bo[ev.buf].buftype == "" and vim.fs.root(ev.buf, ".git")
    if root then
      vim.api.nvim_set_current_dir(root)
    end
  end,
})
