return {
  {
    "nvim-flutter/flutter-tools.nvim",
    event = { "BufReadPre *.dart", "BufNewFile *.dart" },
    cmd = {
      "FlutterRun",
      "FlutterReload",
      "FlutterRestart",
      "FlutterQuit",
      "FlutterDevices",
      "FlutterEmulators",
      "FlutterOutline",
      "FlutterDevLog",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup {
        ui = {
          border = "rounded",
        },
        decorations = {
          statusline = true,
          app_version = true,
          device = true,
        },
        widget_guides = {
          enabled = true,
        },
        closing_tags = {
          highlight = "Comment",
          prefix = ">",
          enabled = true,
        },
        dev_log = {
          enabled = true,
          open_cmd = "tabedit",
        },
        lsp = {
          settings = {
            showTodos = true,
            completeFunctionCalls = false,
            renameFilesWithClasses = "prompt",
          },
        },
        debugger = {
          enabled = true,
          run_via_dap = true,
        },
      }

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client and client.name == "dartls" then
            vim.lsp.document_color.enable(true, { bufnr = ev.buf })
          end
        end,
      })
    end,
  },

  -- flutter-tools manages the dartls LSP itself, so remove it from LazyVim's servers
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = nil,
      },
    },
  },
}
