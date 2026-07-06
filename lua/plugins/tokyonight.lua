return {
  "folke/tokyonight.nvim",
  opts = {
    style = "night",
    transparent = false,
    dim_inactive = true,
    terminal_colors = true,
    styles = {
      floats = "dark",
      sidebars = "dark",
      comments = { italic = true },
      keywords = { italic = true },
      functions = { italic = false },
      variables = {},
      conditionals = { italic = true },
    },
    sidebars = { "qf", "help", "terminal", "NvimTree", "neo-tree" },
    day_brightness = 0.3,
    hide_inactive_statusline = true,
    on_highlights = function(hl, c)
      hl.TelescopeNormal = { bg = c.bg_dark }
      hl.TelescopeBorder = { bg = c.bg_dark, fg = c.bg_dark }
      hl.TelescopePromptNormal = { bg = c.bg_dark }
      hl.TelescopePromptBorder = { bg = c.bg_dark, fg = c.bg_dark }
      hl.TelescopeResultsNormal = { bg = c.bg_dark }
      hl.TelescopeResultsBorder = { bg = c.bg_dark, fg = c.bg_dark }
      hl.TelescopePreviewNormal = { bg = c.bg_dark }
      hl.TelescopePreviewBorder = { bg = c.bg_dark, fg = c.bg_dark }
    end,
  },
}
