-- Fix: Prevent Vim's SQL ftplugin from setting omnifunc to a disabled completion function.
-- The SQL extra disables the autoload (loaded_sql_completion = true), but the ftplugin
-- still sets omnifunc=sqlcomplete#Complete, which doesn't exist → E117 on arrow keys.
return {
  "nvim-treesitter/nvim-treesitter",
  optional = true,
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "sql", "mysql", "plsql" },
      callback = function()
        -- Clear the omnifunc set by Vim's built-in ftplugin
        vim.bo.omnifunc = ""
      end,
    })
  end,
}
