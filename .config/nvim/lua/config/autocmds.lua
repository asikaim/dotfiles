local augroup = vim.api.nvim_create_augroup("CustomGroup", { clear = true })

-- For Neo-tree windows
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = "neo-tree",
    callback = function(opts)
        vim.opt_local.statuscolumn = ""
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        -- Force a redraw of the window
        vim.cmd("redraw")
    end,
})

-- For terminals
vim.api.nvim_create_autocmd("TermOpen", {
    group = augroup,
    callback = function()
        vim.opt_local.statuscolumn = ""
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
    end,
})

return {}
