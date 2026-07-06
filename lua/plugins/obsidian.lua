return {
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = true,
    event = { "BufReadPre *.md" },
    cmd = {
      "ObsidianSearch",
      "ObsidianNew",
      "ObsidianToday",
      "ObsidianQuickSwitch",
      "ObsidianTags",
      "ObsidianWorkspace",
      "ObsidianBacklinks",
      "ObsidianFollowLink",
      "ObsidianToggleCheckbox",
    },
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
