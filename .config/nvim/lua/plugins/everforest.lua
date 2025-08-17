return {
   {
    "neanias/everforest-nvim",
    version = false,
    lazy = false,
    priority = 1000, -- Load this before all other plugins
    config = function()
      require("everforest").setup({
         -- Your config here
         background = "hard",
         transparent_background_level = 2,
         inlay_hints_background = "dimmed",
      })
      -- load the colorscheme here
      vim.cmd([[colorscheme everforest]])
    end,
  },
}
