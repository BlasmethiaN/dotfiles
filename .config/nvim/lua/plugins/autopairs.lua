return {
  "nvim-autopairs",
  -- lazy.nvim loaded this on InsertEnter and nix keeps it in pack/*/opt, so
  -- lze packadds it on the same event. Completion is handled by blink.cmp,
  -- which has no autopairs integration module, so autopairs keeps its standard
  -- keymap-based behaviour.
  event = "InsertEnter",
  after = function()
    require("nvim-autopairs").setup({ check_ts = true })
  end,
}
