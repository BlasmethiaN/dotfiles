return {
  "telescope.nvim",
  cmd = "Telescope",
  -- lua/plugins/lsp.lua requires telescope.builtin from the LspAttach autocmd,
  -- which lazy.nvim resolved through its module loader.
  on_require = { "telescope" },
  after = function()
    require("telescope").setup({})
  end,
}
