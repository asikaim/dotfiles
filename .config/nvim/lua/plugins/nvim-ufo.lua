return {
  "kevinhwang91/nvim-ufo",
  dependencies = {
    "kevinhwang91/promise-async",
  },
  event = "VeryLazy",
  init = function()
    -- Fold options
    vim.opt.foldcolumn = '1'     -- '0' is not bad
    vim.opt.foldlevel = 99       -- Using ufo provider need a large value
    vim.opt.foldlevelstart = 99
    vim.opt.foldenable = true
  end,

  opts = {
    provider_selector = function(bufnr, filetype, buftype)
      return { 'treesitter', 'indent' }
    end,
  },
  keys = {
    { "zR", function() require('ufo').openAllFolds() end, desc = "Open all folds" },
    { "zM", function() require('ufo').closeAllFolds() end, desc = "Close all folds" },
  },
}
