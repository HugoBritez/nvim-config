-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- General
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.spell = false
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.smoothscroll = true

-- Format on save (LazyVim way)
vim.g.lazyvim_format_on_save = true

-- Colorscheme (tokyonight-night — the dark variant)
vim.g.tokyonight_style = "night"

-- Highlight overrides (ported from old astroui config)
-- These run after the tokyonight colorscheme is applied
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "tokyonight",
  callback = function()
    local hl = vim.api.nvim_set_hl
    hl(0, "WinSeparator", { fg = "#1d2030" })
    hl(0, "NormalFloat", { bg = "#16161e" })
    hl(0, "FloatBorder", { fg = "#3b426b", bg = "#16161e" })
    hl(0, "Pmenu", { bg = "#16161e" })
    hl(0, "PmenuSel", { bg = "#2f3b5c" })
    hl(0, "PmenuSbar", { bg = "#1a1b2a" })
    hl(0, "PmenuThumb", { bg = "#3b426b" })
    hl(0, "StatusLine", { bg = "#1a1b2a", fg = "#787c99" })
    hl(0, "StatusLineNC", { bg = "#12131e", fg = "#444b6a" })
    hl(0, "TabLine", { bg = "#12131e", fg = "#444b6a" })
    hl(0, "TabLineSel", { bg = "#2f3b5c", fg = "#c0caf5" })
    hl(0, "TabLineFill", { bg = "#12131e" })
    hl(0, "CursorLine", { bg = "#1d2030" })
    hl(0, "CursorLineNr", { fg = "#ff9e64" })
    hl(0, "LineNr", { fg = "#3b426b" })
    hl(0, "SignColumn", { bg = "#1a1b26" })
    hl(0, "Visual", { bg = "#2f3b5c" })
    hl(0, "VisualNOS", { bg = "#2f3b5c" })
    hl(0, "Search", { bg = "#3b426b", fg = "#c0caf5" })
    hl(0, "IncSearch", { bg = "#ff9e64", fg = "#1a1b26" })
    hl(0, "NvimTreeNormal", { bg = "#13141f" })
    hl(0, "NvimTreeEndOfBuffer", { bg = "#13141f" })
  end,
})
