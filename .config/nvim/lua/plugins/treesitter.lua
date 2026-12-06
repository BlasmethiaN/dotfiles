-- The parsers come from nixpkgs (nvim-treesitter.withAllGrammars), so there is
-- no `ensure_installed` and no `:TSUpdate` build step anymore.
-- nvim-treesitter-legacy keeps the master-branch API used below.
return {
  "nvim-treesitter",
  -- lazy.nvim's VeryLazy
  event = "DeferredUIEnter",
  after = function()
    require("nvim-treesitter.configs").setup({
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
