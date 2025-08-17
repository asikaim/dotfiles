return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    local lspconfig = require("lspconfig")
    -- Setup mason-lspconfig first
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "rust_analyzer",
        "clangd",
        "texlab",
        "jsonls",
        "bashls",
        "cssls",
        "html"
      }
    })

    -- Then setup all the LSP servers
    local servers = {
      "lua_ls",
      "ts_ls",
      "pyright",
      "rust_analyzer",
      "clangd",
      "texlab",
      "jsonls",
      "bashls",
      "cssls",
      "html"
    }

    -- Set up each server with default configuration
      for _, lsp in ipairs(servers) do
         if lsp == "lua_ls" then
            lspconfig[lsp].setup({
               settings = {
                  Lua = {
                     diagnostics = {
                        globals = { "vim" }
                     }
                  }
               }
            })
         else
            lspconfig[lsp].setup({})
         end
      end
   end
}
