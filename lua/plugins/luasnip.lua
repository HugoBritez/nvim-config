return {
  -- LuaSnip snippet engine
  {
    "L3MON4D3/LuaSnip",
    config = function()
      require("luasnip.loaders.from_lua").load({
        paths = { vim.fn.stdpath("config") .. "/snippets" },
      })
    end,
  },

  -- Disable friendly-snippets (we use our own)
  {
    "rafamadriz/friendly-snippets",
    enabled = false,
  },

  -- Override blink.cmp to use LuaSnip
  {
    "saghen/blink.cmp",
    dependencies = {
      "L3MON4D3/LuaSnip",
    },
    opts = function(_, opts)
      opts.snippets = opts.snippets or {}
      opts.snippets.preset = "luasnip"
      opts.snippets.expand = function(snippet)
        require("luasnip").lsp_expand(snippet)
      end
    end,
  },
}
