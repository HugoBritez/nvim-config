-- Seamless navigation between nvim splits and tmux panes
-- Ctrl+h/j/k/l to move between nvim splits AND tmux panes
--
-- LazyVim loads its keymaps.lua inside the VeryLazy autocmd, which
-- overrides any mappings we set. We use vim.schedule to apply our
-- mappings AFTER VeryLazy completes (same pattern as LazyVim's own
-- mini-animate extra).
return {
  "christoomey/vim-tmux-navigator",
  lazy = false,
  init = function()
    -- Remove LazyVim's defaults AFTER VeryLazy has finished loading keymaps
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      once = true,
      callback = function()
        vim.schedule(function()
          -- Delete LazyVim's default window navigation mappings
          pcall(vim.keymap.del, "n", "<C-h>")
          pcall(vim.keymap.del, "n", "<C-j>")
          pcall(vim.keymap.del, "n", "<C-k>")
          pcall(vim.keymap.del, "n", "<C-l>")

          -- Set navigator keymaps
          vim.keymap.set("n", "<C-h>", "<CMD>TmuxNavigateLeft<CR>", { desc = "Tmux: navigate left" })
          vim.keymap.set("n", "<C-j>", "<CMD>TmuxNavigateDown<CR>", { desc = "Tmux: navigate down" })
          vim.keymap.set("n", "<C-k>", "<CMD>TmuxNavigateUp<CR>", { desc = "Tmux: navigate up" })
          vim.keymap.set("n", "<C-l>", "<CMD>TmuxNavigateRight<CR>", { desc = "Tmux: navigate right" })
          vim.keymap.set("n", "<C-\\>", "<CMD>TmuxNavigatePrevious<CR>", { desc = "Tmux: navigate previous" })
        end)
      end,
    })
  end,
}
