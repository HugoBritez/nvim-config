return {
  "nvim-treesitter/nvim-treesitter",
  optional = true,
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "sql", "mysql", "plsql" },
      callback = function()
        vim.schedule(function()
          vim.bo.omnifunc = ""
          vim.b.loaded_sql_completion = true
        end)
      end,
    })
  end,
}
