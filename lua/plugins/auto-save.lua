return {
  -- Auto-save with snacks (already installed)
  {
    "folke/snacks.nvim",
    opts = {
      auto = {
        enable = true,
        events = { "InsertLeave", "TextChanged", "FocusLost" },
      },
    },
  },
}
