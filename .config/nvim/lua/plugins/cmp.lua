-- cmp sources live in the after/ directory of their plugin, so they need the
-- lzextras loader instead of a plain packadd.
local load_with_after = require("lzextras").loaders.with_after

return {
  {
    "nvim-cmp",
    event = "InsertEnter",
    -- lazy.nvim resolved `require("cmp")` from the cmp sources through its
    -- module loader; on_require does the same here.
    on_require = { "cmp" },
    after = function()
      local cmp = require("cmp")
      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-n>"] = cmp.mapping.select_next_item(),
          ["<C-p>"] = cmp.mapping.select_prev_item(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
        }),
        sources = {
          { name = "nvim_lsp" },
          { name = "buffer" },
          { name = "path" },
        },
      })
    end,
  },
  -- these used to be `dependencies` of nvim-cmp. Their after/ scripts require
  -- the `cmp` module, so they load right after nvim-cmp is on the runtimepath
  -- and before its setup runs.
  { "cmp-nvim-lsp", on_plugin = "nvim-cmp", load = load_with_after },
  { "cmp-buffer", on_plugin = "nvim-cmp", load = load_with_after },
  { "cmp-path", on_plugin = "nvim-cmp", load = load_with_after },
  { "LuaSnip", on_plugin = "nvim-cmp" },
}
