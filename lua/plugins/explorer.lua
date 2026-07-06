return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    opts.explorer = opts.explorer or {}
    opts.picker = opts.picker or {}
    opts.picker.exclude = { "node_modules" }
    opts.picker.sources = opts.picker.sources or {}
    opts.picker.sources.explorer = opts.picker.sources.explorer or {}
    opts.picker.sources.explorer.hidden = true
    opts.picker.sources.explorer.ignored = true
    opts.picker.sources.files = opts.picker.sources.files or {}
    opts.picker.sources.files.hidden = true
    opts.picker.sources.files.ignored = true
  end,
}
