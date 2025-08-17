return {
  "saghen/blink.cmp",
  dependencies = {
    "saghen/blink.compat",
    "mikavilpas/blink-ripgrep.nvim",
    "olimorris/codecompanion.nvim",
  },
  build = "cargo build --release",
  config = function()
    -- Setup compatibility first
    require('blink.compat').setup({})
    -- Then setup blink.cmp
    require('blink.cmp').setup({
      cmdline = {
         keymap = {
            preset = "default",
            ["<C-y>"] = { "show", "show_documentation", "hide_documentation" },
            ["<C-e>"] = { "hide", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-b>"] = { "scroll_documentation_up", "fallback" },
            ["<C-f>"] = { "scroll_documentation_down", "fallback" },
            ["<Tab>"] = {
               function(cmp)
                  if cmp.snippet_active() then
                     return cmp.accept()
                  else
                     return cmp.select_and_accept()
                  end
               end,
               "snippet_forward",
               "fallback",
            },
            ["<S-Tab>"] = { "snippet_backward", "fallback" },
         },
         sources = {}, -- Moved here from sources.cmdline
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer", "ripgrep", "codecompanion" },
        -- cmdline = {}, -- Removed this line
        providers = {
          lsp = {
            name = "lsp",
            enabled = true,
            module = "blink.cmp.sources.lsp",
            score_offset = 100,
          },
          path = {
            name = "Path",
            module = "blink.cmp.sources.path",
            score_offset = 95,
          },
          snippets = {
            name = "snippets",
            enabled = true,
            module = "blink.cmp.sources.snippets",
            score_offset = 90,
          },
          buffer = {
            name = "Buffer",
            enabled = true,
            module = "blink.cmp.sources.buffer",
            score_offset = 85,
          },
          ripgrep = {
            module = "blink-ripgrep",
            name = "Ripgrep",
            enabled = true,
            score_offset = 80,
            opts = {
              prefix_min_len = 3,
              context_size = 5,
              max_filesize = "1M",
              project_root_marker = ".git",
              project_root_fallback = true,
              search_casing = "--ignore-case",
              fallback_to_regex_highlighting = true,
            }
          },
          codecompanion = {
            name = "CodeCompanion",
            module = "codecompanion.providers.completion.blink",
            enabled = true,
          },
        },
      },
      completion = {
        menu = {
          draw = {
            treesitter = { "lsp" },
          },
          border = "rounded",
          auto_show = function(ctx)
            return ctx.mode ~= "cmdline" or not vim.tbl_contains({ "/", "?" }, vim.fn.getcmdtype())
          end,
        },
        ghost_text = {
          enabled = false,
          show_with_selection = true,
          show_without_selection = false,
        },
        accept = {
          auto_brackets = {
            kind_resolution = {
              blocked_filetypes = { "typescriptreact", "javascriptreact", "vue", "codecompanion" },
            },
          },
        },
        trigger = { show_on_keyword = true },
        documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = "rounded" } },
      },
      signature = { enabled = true },
    })
  end,
}
