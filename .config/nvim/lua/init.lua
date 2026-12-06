vim.g.mapleader = " "

-- CyberTheme used to be a lazy.nvim `dir` plugin with lazy = false and
-- priority = 1000. It lives in this config directory (lua/cybertheme +
-- colors/CyberTheme.lua), so applying it here keeps the same eager behavior.
vim.opt.termguicolors = true
vim.cmd.colorscheme("CyberTheme")

-- The plugins themselves are provided by nix (see lib/neovim-specs.nix in the
-- nixos repo); these modules only hold the lze specs / setup calls.
local spec_modules = {
  "plugins.dashboard",
  "plugins.lsp",
  "plugins.oil",
  "plugins.telescope",
  "plugins.trouble",
  "plugins.which-key",
  "plugins.easymotion",
  "plugins.copilot",
  "plugins.general",
  "plugins.autopairs",
  "plugins.autotag",
  "plugins.markdown",
}

local specs = {}
for _, mod in ipairs(spec_modules) do
  local spec = require(mod)
  if vim.islist(spec) then
    vim.list_extend(specs, spec)
  else
    table.insert(specs, spec)
  end
end

require("lze").load(specs)

-- Built-in treesitter: no plugin to load, just the autocmd that starts
-- highlighting per filetype.
require("plugins.treesitter")

require("settings")
