return {
  "m4xshen/smartcolumn.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
   colorcolumn = "80",
   disabled_filetypes = { "help", "text", "markdown" },
   scope = "file",
   editorconfig = true,
  }
}
