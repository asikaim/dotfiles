return {
  "petertriho/nvim-scrollbar",
  event = "BufReadPre",
  dependencies = {
    "neanias/everforest-nvim",
    "lewis6991/gitsigns.nvim",
  },
  config = function()
    require("scrollbar.handlers.gitsigns").setup()
    require("scrollbar").setup({
      -- You can add any custom configuration here
      show = true,
      handle = {
        text = " ",
        color = nil,
        hide_if_all_visible = true,
      },
      marks = {
        Search = { color = "yellow" },
        Error = { color = "red" },
        Warn = { color = "orange" },
        Info = { color = "blue" },
        Hint = { color = "green" },
        Misc = { color = "purple" },
      },
      handlers = {
        cursor = true,
        diagnostic = true,
        gitsigns = true,
        handle = true,
        search = false,
      },
    })
  end,
}
