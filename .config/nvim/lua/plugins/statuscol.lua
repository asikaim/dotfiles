return {
  "luukvbaal/statuscol.nvim",
  enabled = true,
  config = function()
    local builtin = require("statuscol.builtin")
    vim.opt.number = true
    vim.opt.relativenumber = true
    vim.opt.fillchars:append({
      foldopen = "",   -- Right arrow for closed folds
      foldclose = "",  -- Down arrow for open folds
      foldsep = " ",   -- Vertical line for foldable lines that aren't folded yet
    })
    vim.api.nvim_set_hl(0, "FoldOpen", { fg = "#859289" })
    vim.api.nvim_set_hl(0, "FoldClosed", { fg = "#859289" })
    require("statuscol").setup({
      setopt = true,
      ft_ignore = nil,       -- Lua table with 'filetype' values for which 'statuscolumn' will be unset
      bt_ignore = nil,       -- Lua table with 'buftype' values for which 'statuscolumn' will be unset
      relculright = true,   -- whether to right-align the cursor line number with 'relativenumber' set
      segments = {
         {
            text = { builtin.lnumfunc },
            condition = { builtin.not_empty },
            click = "v:lua.ScLa",
            sign = {
               --colwidth = 1,        -- number of display cells per sign in this segment
               --fillchar = "",      -- character used to fill a segment with less signs than maxwidth
               wrap = false,
            }
         },
         {
            text = { "│" },
            hl = "StatusColumnBorder"
         },
         {
            click = "v:lua.ScSa",
            condition = { builtin.not_empty },
            sign = {
               name = { ".*" },     -- Match any sign name
               text = { ".*" },     -- Match any sign text
               namespace = { ".*" }, -- Match any namespace
               maxwidth = 2,        -- Maximum number of signs to show
               colwidth = 1,        -- Fixed width for each sign
               fillchar = " ",      -- Character for empty space
               fillcharhl = nil,    -- Highlight for fill char (uses SignColumn if nil)
            }
         },
         {
            text = { " ", builtin.foldfunc, " " },
            click = "v:lua.ScFa",
            hl = "FoldColumn",
            condition = { true },
         },
      },
      clickmod = "c",         -- modifier used for certain actions in the builtin clickhandlers:
                              -- "a" for Alt, "c" for Ctrl and "m" for Meta.
      clickhandlers = {       -- builtin click handlers, keys are pattern matched
         Lnum                    = builtin.lnum_click,
         FoldClose               = builtin.foldclose_click,
         FoldOpen                = builtin.foldopen_click,
         FoldOther               = builtin.foldother_click,
         DapBreakpointRejected   = builtin.toggle_breakpoint,
         DapBreakpoint           = builtin.toggle_breakpoint,
         DapBreakpointCondition  = builtin.toggle_breakpoint,
         ["diagnostic/signs"]    = builtin.diagnostic_click,
         gitsigns                = builtin.gitsigns_click,
      },
    })
  end,
  --vim.api.nvim_set_hl(0, "StatusColumnBorder", { fg = "#859289" })  -- Use any color you prefer
}
