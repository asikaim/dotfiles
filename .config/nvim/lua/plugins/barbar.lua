return {
  "romgrk/barbar.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  keys = {
      -- Buffer navigation
      { "<C-Right>", "<Cmd>BufferNext<CR>", desc = "Next buffer" },
      { "<C-Left>", "<Cmd>BufferPrevious<CR>", desc = "Previous buffer" },
      -- Buffer management
      {
         -- Confirm save while closing buffer
        "<leader>bd",
        function()
          if vim.bo.modified then
            local choice = vim.fn.confirm(("Save changes to %q?"):format(vim.fn.bufname()), "&Yes\n&No\n&Cancel")
            if choice == 1 then -- Yes
              vim.cmd.write()
              vim.cmd.BufferClose()
            elseif choice == 2 then -- No
              vim.cmd.BufferClose({ bang = true })
            end
          else
            vim.cmd.BufferClose()
          end
        end,
        desc = "Delete Buffer",
      },
      { "<leader>bD", "<Cmd>BufferClose!<CR>", desc = "Delete Buffer (Force)" },
      { "<leader>bo", "<Cmd>BufferCloseAllButCurrent<CR>", desc = "Close other buffers" },
      { "<leader>bp", "<Cmd>BufferPin<CR>", desc = "Pin buffer" },
      { "<leader>bgp", "<Cmd>BufferGotoPinned<CR>", desc = "Go to pinned buffer" },
      { "<leader>br", "<Cmd>BufferRestore<CR>", desc = "Restore buffer" },
      -- Go to specific buffer (1-9)
      { "<leader>1", "<Cmd>BufferGoto 1<CR>", desc = "Go to buffer 1" },
      { "<leader>2", "<Cmd>BufferGoto 2<CR>", desc = "Go to buffer 2" },
      { "<leader>3", "<Cmd>BufferGoto 3<CR>", desc = "Go to buffer 3" },
      { "<leader>4", "<Cmd>BufferGoto 4<CR>", desc = "Go to buffer 4" },
      { "<leader>5", "<Cmd>BufferGoto 5<CR>", desc = "Go to buffer 5" },
      { "<leader>6", "<Cmd>BufferGoto 6<CR>", desc = "Go to buffer 6" },
      { "<leader>7", "<Cmd>BufferGoto 7<CR>", desc = "Go to buffer 7" },
      { "<leader>8", "<Cmd>BufferGoto 8<CR>", desc = "Go to buffer 8" },
      { "<leader>9", "<Cmd>BufferGoto 9<CR>", desc = "Go to buffer 9" },
      { "<leader>0", "<Cmd>BufferLast<CR>", desc = "Go to last buffer" },
  },
  opts = {
    -- Set the filetypes which barbar will offset itself for
    sidebar_filetypes = {
       ['neo-tree'] = {
         --event = 'BufWipeout',
         text = "Neo-Tree",
         align = "left"
      },
    },

   icons = {
      -- Configure the base icons on the bufferline.
      -- Valid options to display the buffer index and -number are `true`, 'superscript' and 'subscript'
      buffer_index = false,
      buffer_number = false,
      button = '',
      -- Enables / disables diagnostic symbols
      diagnostics = {
         [vim.diagnostic.severity.ERROR] = {enabled = true, icon = 'ﬀ'},
         [vim.diagnostic.severity.WARN] = {enabled = false},
         [vim.diagnostic.severity.INFO] = {enabled = false},
         [vim.diagnostic.severity.HINT] = {enabled = true},
      },
      gitsigns = {
         added = {enabled = true, icon = '+'},
         changed = {enabled = true, icon = '~'},
         deleted = {enabled = true, icon = '-'},
      },
      filetype = {
         -- Sets the icon's highlight group.
         -- If false, will use nvim-web-devicons colors
         custom_colors = false,

         -- Requires `nvim-web-devicons` if `true`
         enabled = true,
      },
      separator = {left = '│', right = ' '},

      -- If true, add an additional separator at the end of the buffer list
      separator_at_end = true,
      -- Configure the icons on the bufferline when modified or pinned.
      -- Supports all the base icon options.
      modified = {button = '●'},
      pinned = {button = '', filename = true},
      -- Configure the icons on the bufferline based on the visibility of a buffer.
      -- Supports all the base icon options, plus `modified` and `pinned`.
      alternate = {filetype = {enabled = false}},
      current = {buffer_index = false},
      inactive = {
         button = '×',
         separator = {left = '│', right = ''},
      },
      visible = {modified = {buffer_number = false}},
   },
   insert_at_end = true,
   separator = {left = '│', right = ''},
   -- Enable/disable animations
   animation = true,
   -- Automatically hide the tabline when there are this many buffers left.
   -- Set to any value >=0 to enable.
   auto_hide = false,
   -- Enable/disable current/total tabpages indicator (top right corner)
   tabpages = false,
   -- Enables/disable clickable tabs
   --  - left-click: go to buffer
   --  - middle-click: delete buffer
   clickable = true,
  },
}
