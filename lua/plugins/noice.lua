return {
  "folke/noice.nvim",
  event = "UIEnter",
  dependencies = {
    "MunifTanjim/nui.nvim",
  },
  opts = {
    lsp = {
      override = {
        "vim.lsp.util.convert_input_to_markdown_lines",
        "vim.lsp.util.stylify_markdown",
        "vim.lsp.protocol.make_client_capabilities",
      },
      signature = { enabled = false },
    },
    presets = {
      bottom_search = true,
      command_palette = true,
      long_message_to_split = true,
      inc_rename = true,
      lsp_doc_border = true,
    },
    routes = {
      {
        filter = { event = "msg_showmode" },
        opts = { skip = true },
      },
    },
  },
}
