return {
  {
    "yetone/avante.nvim",
    opts = {
      provider = "gemini",
      gemini = {
        model = "gemini-2.5-flash",
        temperature = 0,
        max_tokens = 8192,
      },
    },
  },
}
