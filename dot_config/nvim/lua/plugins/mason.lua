---@type LazySpec
return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "golangci-lint",
        "shellcheck",
        "tflint",
        "jsonlint",
        "yamllint",
        "hadolint",
      },
    },
  },
}
