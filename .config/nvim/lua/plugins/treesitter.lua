-- Built-in treesitter (Neovim 0.12): the nvim-treesitter plugin is gone, so
-- there is no `ensure_installed`, no `prefer_git` and no
-- `require("nvim-treesitter.configs").setup()`.
--
-- The parsers come from nixpkgs `tree-sitter-grammars` (see
-- lib/neovim-specs.nix in the nixos repo); they sit on the runtimepath as
-- `parser/<lang>.so` inside pack/*/start, which is what `vim.treesitter.start`
-- looks for.
--
-- Indentation is left to Neovim's own `indentexpr`/`cindent`: the
-- `v:lua.require'nvim-treesitter'.indentexpr()` API only exists in the plugin.

-- Filetypes whose name differs from the parser name.
vim.treesitter.language.register("javascript", "javascriptreact")
vim.treesitter.language.register("tsx", "typescriptreact")

local group = vim.api.nvim_create_augroup("BuiltInTreesitter", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(ev)
    -- `vim.treesitter.start` throws when no parser is available for the
    -- filetype; those buffers simply keep the plain highlighting.
    pcall(vim.treesitter.start, ev.buf, ev.match)
  end,
})
