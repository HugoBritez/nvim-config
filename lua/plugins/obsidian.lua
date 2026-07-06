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
          name = "work",
          path = vim.fn.expand("~") .. "/Repos/obsidian/work",
        },
      },
      ui = {
        enable = false,
      },
    },
  },
}
