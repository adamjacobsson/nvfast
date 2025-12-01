return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  lazy = false,
  config = function()
    require("catppuccin").setup({
      flavour = "mocha",
      transparent_background = false,
      color_overrides = {
        mocha = {
          base = "#181825",
          mantle = "#181825",
        },
      },
      integrations = {
        gitsigns = true,
        nvimtree = true,
        treesitter = true,
      },
    })
    vim.cmd.colorscheme("catppuccin-mocha")
  end,
}
