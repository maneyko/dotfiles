local enable_treesitter = {
  "dockerfile",
  "json",
  "lua",
  "markdown",
  "php",
  "python",
  "ruby",
  "terraform",
  "query", -- .scm files for Neovim
  "jq",
  "sql",
  "yaml",
  "gotmpl",
  "ini",
  "helm",
  "help",

  -- Current issues with Bash
  --   * Treesitter nodes structure:
  --     * No interpolation in heredocs
  --     * Variables references like like "$1m" not highlighting correctly (thinks `1m` is name, instead of just `1`)
  --     * [x] Heredoc ending indentation not showing warnings when not at beginning of line
  --     * The following does not highlight $b as a variable: echo $a/1/$b/2
  -- "sh",
}

require("config.treesitter.predicates.bash.is-posix")

vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    if vim.tbl_contains(enable_treesitter, ev.match) then
      vim.treesitter.start(ev.buf)
    else
      vim.treesitter.stop(ev.buf)
    end
  end,
})
