---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      highlight = true,
      indent = true,
      auto_install = true,
      ensure_installed = {
        "lua",
        "vim",
        "go",
        "gomod",
        "gosum",
        "bash",
        "terraform",
        "hcl",
        "json",
        "jsonc",
        "yaml",
        "dockerfile",
      },
    },
  },
}
