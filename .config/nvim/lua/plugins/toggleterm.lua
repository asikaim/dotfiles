return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
      { "<leader>n", "<cmd>lua NODE_TOGGLE()<CR>", desc = "Toggle Node terminal" },
      { "<leader>p", "<cmd>lua PYTHON_TOGGLE()<CR>", desc = "Toggle Python terminal" },
      { "<leader>f", "<cmd>ToggleTerm direction=float<CR>", desc = "Toggle floating terminal" },
      { "<leader>h", "<cmd>ToggleTerm size=10 direction=horizontal<CR>", desc = "Toggle horizontal terminal" },
      { "<leader>v", "<cmd>ToggleTerm size=80 direction=vertical<CR>", desc = "Toggle vertical terminal" },
      { "<leader>g", "<cmd>lua LAZYGIT_TOGGLE()<CR>", desc = "Toggle LazyGit" }
  },
  config = function()
    local toggleterm = require("toggleterm")
    toggleterm.setup({
      size = 20,
      open_mapping = [[<c-+>]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      auto_scroll = true,
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },
    })

    -- Terminal keymaps
    local function set_terminal_keymaps()
      local opts = {noremap = true}
      -- Only ESC to exit terminal mode
      vim.api.nvim_buf_set_keymap(0, 't', '<esc>', [[<C-\><C-n>]], opts)
      -- Use Ctrl + Arrow keys for navigation
      vim.api.nvim_buf_set_keymap(0, 't', '<C-Left>', [[<C-\><C-n><C-W>h]], opts)
      vim.api.nvim_buf_set_keymap(0, 't', '<C-Down>', [[<C-\><C-n><C-W>j]], opts)
      vim.api.nvim_buf_set_keymap(0, 't', '<C-Up>', [[<C-\><C-n><C-W>k]], opts)
      vim.api.nvim_buf_set_keymap(0, 't', '<C-Right>', [[<C-\><C-n><C-W>l]], opts)
    end

    -- Auto-apply terminal keymaps
    vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')

    -- Lazygit terminal setup
    local Terminal = require("toggleterm.terminal").Terminal
    local lazygit = Terminal:new({ cmd = "lazygit", hidden = true })
    local python = Terminal:new({ cmd = "python", hidden = true, direction = 'vertical'  })
    local node = Terminal:new({ cmd = "node", hidden = true, direction = 'vertical'  })
    -- Make lazygit toggle function available globally
    _G.LAZYGIT_TOGGLE = function()
      lazygit:toggle()
    end
    _G.PYTHON_TOGGLE = function ()
       python:toggle()
    end
    _G.NODE_TOGGLE = function ()
       node:toggle()
    end

    function _G.set_terminal_keymaps()
      local opts = {buffer = 0}
      -- Keep just the escape from terminal mode
      vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
      -- Optional: Arrow key window navigation if you want it
      vim.keymap.set('t', '<C-Left>', [[<Cmd>wincmd h<CR>]], opts)
      vim.keymap.set('t', '<C-Down>', [[<Cmd>wincmd j<CR>]], opts)
      vim.keymap.set('t', '<C-Up>', [[<Cmd>wincmd k<CR>]], opts)
      vim.keymap.set('t', '<C-Right>', [[<Cmd>wincmd l<CR>]], opts)
   end
   vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
  end,

}
