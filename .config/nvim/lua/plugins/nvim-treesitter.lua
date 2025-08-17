return {
   "nvim-treesitter/nvim-treesitter",
   opts = {
      ensure_installed = { "lua", "python", "javascript" }, -- languages you use
      highlight = { enable = true },
      indent = { enable = true },
      fold = { enable = true }  -- Make sure folding is enabled
   },
   build = ":TSUpdate",
}
