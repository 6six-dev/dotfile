return {
  "LazyVim/LazyVim",
  opts = {
    colorscheme = function()
      require("matugen").setup()
      vim.g.colors_name = "base16" -- Ez jelzi a többi pluginnek (pl. lualine), hogy ez a téma aktív
    end,
  },
}
