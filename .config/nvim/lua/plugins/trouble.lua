return {
  "trouble.nvim",
  cmd = "Trouble",
  after = function()
    require("trouble").setup({})
  end,
}
