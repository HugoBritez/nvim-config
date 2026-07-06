return {
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = true,
    event = "BufReadPre " .. vim.fn.expand("~") .. "/Library/Mobile Documents/iCloud~md~obsidian/Documents/**.md",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      workspaces = {
        {
          name = "vault",
          path = vim.fn.expand("~") .. "/Library/Mobile Documents/iCloud~md~obsidian/Documents",
        },
      },
      ui = {
        enable = false,
      },
    },
  },
}
