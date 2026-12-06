-- oil.nvim had no triggers in the old lazy.nvim spec (only `opts`), so it stays
-- eager and nix puts it in pack/*/start; lze must not packadd it.
return {
  "oil.nvim",
  load = function() end,
  after = function()
    require("oil").setup({
      view_options = {
        show_hidden = true,
      },
    })
  end,
}
