return {
  "nvim-autopairs",
  -- lazy.nvim loaded this on InsertEnter; nvim-cmp is triggered by the same
  -- event, so loading right after it keeps the original timing while making
  -- sure `require("cmp")` below resolves.
  on_plugin = "nvim-cmp",
  after = function()
    require("nvim-autopairs").setup({ check_ts = true })
    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp = require("cmp")
    cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
  end,
}
