return {
  "nvim-ts-autotag",
  ft = { "html", "xml", "javascriptreact", "typescriptreact" },
  after = function()
    require("nvim-ts-autotag").setup()
  end,
}
