---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    local null_ls = require "null-ls"
    opts.sources = require("astrocore").list_insert_unique(opts.sources, {
      null_ls.builtins.diagnostics.golangci_lint,
      null_ls.builtins.diagnostics.tflint,
      null_ls.builtins.diagnostics.yamllint,
      null_ls.builtins.diagnostics.jsonlint,
      null_ls.builtins.diagnostics.hadolint,
    })
  end,
}
