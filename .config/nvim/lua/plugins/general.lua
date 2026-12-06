-- blink.lib and blink.cmp are eager (nix puts them in pack/*/start), so lze
-- must not packadd them; only the setup call lives here.
return {
  {
    "blink.cmp",
    load = function() end,
    after = function()
      require("blink.cmp").setup({
        -- same keys the old nvim-cmp mapping used
        keymap = {
          preset = "default",
          ["<C-n>"] = { "select_next", "fallback" },
          ["<C-p>"] = { "select_prev", "fallback" },
          ["<CR>"] = { "accept", "fallback" },
        },
        sources = {
          default = { "lsp", "path", "buffer" },
        },
        -- blink.lib only ships the downloader, so use the pure lua matcher
        -- instead of trying to fetch the rust binary at runtime.
        fuzzy = { implementation = "lua" },
      })
    end,
  },
}
