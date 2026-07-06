-- Keymaps are automatically loaded before lazy.nvim startup
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Quicker leader to find files (like AstroNvim had)
--
map("n", "<Leader><Leader>", function() require("lazyvim.util").pick "files" end, { desc = "Find files" })

-- End/Start of line with Alt+arrows
map("n", "<C-e>", "$", { desc = "End of line" })
map("n", "<C-a>", "0", { desc = "Start of line" })
map("i", "<C-e>", "<C-o>$", { desc = "End of line" })
map("i", "<C-a>", "<C-o>0", { desc = "Start of line" })

-- Go to impl whit i and also I
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })

-- Close all buffers
map("n", "<leader>bc", function()
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[bufnr].buflisted and bufnr ~= vim.api.nvim_get_current_buf() then
      vim.api.nvim_buf_delete(bufnr, { force = false })
    end
  end
end, { desc = "Close All Others" })

-- Flutter keymaps (<leader>F)
map("n", "<leader>Fr", "<cmd>FlutterReload<CR>", { desc = "Hot Reload" })
map("n", "<leader>FR", "<cmd>FlutterRestart<CR>", { desc = "Hot Restart" })
map("n", "<leader>Ff", "<cmd>FlutterRun<CR>", { desc = "Run" })
map("n", "<leader>Fq", "<cmd>FlutterQuit<CR>", { desc = "Quit" })
map("n", "<leader>Fd", "<cmd>FlutterDevices<CR>", { desc = "Devices" })
map("n", "<leader>Fe", "<cmd>FlutterEmulators<CR>", { desc = "Emulators" })
map("n", "<leader>Fo", "<cmd>FlutterOutline<CR>", { desc = "Outline" })
map("n", "<leader>Fl", "<cmd>FlutterDevLog<CR>", { desc = "Dev Log" })
map("n", "<leader>Fc", "<cmd>Telescope flutter commands<CR>", { desc = "Commands (Telescope)" })

-- Obsidian keymaps (<leader>o)
map("n", "<leader>os", "<cmd>ObsidianSearch<CR>", { desc = "Search Notes" })
map("n", "<leader>on", "<cmd>ObsidianNew<CR>", { desc = "New Note" })
map("n", "<leader>od", "<cmd>ObsidianToday<CR>", { desc = "Daily Note" })
map("n", "<leader>oo", "<cmd>ObsidianQuickSwitch<CR>", { desc = "Quick Switch" })
map("n", "<leader>ot", "<cmd>ObsidianTags<CR>", { desc = "Tags" })
map("n", "<leader>ow", "<cmd>ObsidianWorkspace<CR>", { desc = "Workspace" })
map("n", "<leader>ob", "<cmd>ObsidianBacklinks<CR>", { desc = "Backlinks" })
map("n", "<leader>ol", "<cmd>ObsidianFollowLink<CR>", { desc = "Follow Link" })
map("n", "<leader>ox", "<cmd>ObsidianToggleCheckbox<CR>", { desc = "Toggle Checkbox" })
