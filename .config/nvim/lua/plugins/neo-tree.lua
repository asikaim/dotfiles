return {
   "nvim-neo-tree/neo-tree.nvim",
   branch = "v3.x",
   dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      -- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
   },
   keys = {
      { "<leader>t", "<cmd>Neotree filesystem toggle<CR>", desc = "Toggle NeoTree", nowait = true },
   },
   opts = {
      event_handlers = {
         {
            event = "neo_tree_buffer_enter",
            handler = function()
                vim.opt_local.statuscolumn = ""
                vim.opt_local.number = false
                vim.opt_local.relativenumber = false
                vim.opt_local.signcolumn = "no"
            end
         },
      },
      window = {
         auto_close = true,
         position = "left", -- left, right, top, bottom, float, current
         width = 20, -- applies to left and right positions
         height = 15, -- applies to top and bottom positions
         auto_expand_width = true, -- expand the window when file exceeds the window width. does not work with position = "float"
      },
      source_selector = {
         winbar = false, -- toggle to show selector on winbar
         statusline = false, -- toggle to show selector on statusline
         -- sources = {
            -- { source = "filesystem" },
            -- { source = "git_status" },
            -- { source = "buffers" }
         -- },
      },
      close_if_last_window = false,
   }
}
