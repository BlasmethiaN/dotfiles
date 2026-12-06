return {
  "which-key.nvim",
  -- lazy.nvim's VeryLazy
  event = "DeferredUIEnter",
  after = function()
    require("which-key").setup({})
  end,
}
