return {
   "nvimdev/indentmini.nvim",
   config = function()
      require("indentmini").setup() -- use default config
      -- Set regular indent lines to be slightly visible against background
      vim.api.nvim_set_hl(0, "IndentLine", { fg = "#475258" })

      -- Set current indent line to be more prominent
      vim.api.nvim_set_hl(0, "IndentLineCurrent", { fg = "#859289" })
   end,
}
