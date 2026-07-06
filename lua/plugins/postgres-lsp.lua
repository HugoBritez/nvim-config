return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        postgres_lsp = {
          mason = "postgrestools",
          autostart = true,
          filetypes = { "sql", "mysql", "pgsql" },
        },
      },
    },
  },
}
