local statuscol = {}
local clickhandlers = {}

-- Handler to toggle a fold when a fold icon is clicked
clickhandlers.FoldToggle = function(lnum)
    local foldclosed = vim.fn.foldclosed(lnum)
    if foldclosed == -1 then
        -- No fold, so open fold
        vim.fn.foldopen(lnum)
    else
        -- Fold is closed, so open it
        vim.fn.foldclose(lnum)
    end
end

-- Handler to toggle diagnostics when clicked
clickhandlers.Diagnostic = function(lnum)
    local diagnostics = vim.diagnostic.get(0, {lnum = lnum - 1})
    if #diagnostics > 0 then
        -- Show diagnostic info in a floating window or jump to the first diagnostic
        vim.diagnostic.open_float(0, {lnum = lnum - 1})
    end
end

-- Helper function to get signs at current line
local function get_signs()
    local signs = {}
    -- Get all signs at the current line
    local buf = vim.fn.bufnr('%')
    local lnum = vim.v.lnum

    -- Get diagnostic signs
    local diagnostics = vim.diagnostic.get(buf, { lnum = lnum - 1 })
    if #diagnostics > 0 then
        -- Sort by severity (highest severity first)
        table.sort(diagnostics, function(a, b)
            return a.severity < b.severity
        end)
        -- Get the highest severity diagnostic
        local severity = diagnostics[1].severity
        local sign = ({
            [vim.diagnostic.severity.ERROR] = "✗",
            [vim.diagnostic.severity.WARN] = "⚠",
            [vim.diagnostic.severity.INFO] = "ℹ",
            [vim.diagnostic.severity.HINT] = "➤",
        })[severity]
        if sign then
            table.insert(signs, {
                sign = sign,
                name = ({
                    [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
                    [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
                    [vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
                    [vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
                })[severity]
            })
        end
    end

    -- Get git signs
    local gitsigns = vim.b.gitsigns_status_dict
    if gitsigns then
        local git_lnum = lnum
        local status = gitsigns.hunks and vim.tbl_filter(function(hunk)
            return git_lnum >= hunk.start and git_lnum <= hunk.start + hunk.count - 1
        end, gitsigns.hunks)[1]

        if status then
            local sign = ({
                add = "▎",
                change = "▎",
                delete = "▁",
                changedelete = "▎",
            })[status.type]
            if sign then
                table.insert(signs, {
                    sign = sign,
                    name = "GitSigns" .. status.type:gsub("^%l", string.upper)
                })
            end
        end
    end

    return signs
end

statuscol.folds = function()
    local foldlevel = vim.fn.foldlevel(vim.v.lnum)
    local foldlevel_before = vim.fn.foldlevel((vim.v.lnum - 1) >= 1 and vim.v.lnum - 1 or 1)
    local foldlevel_after = vim.fn.foldlevel((vim.v.lnum + 1) <= vim.fn.line("$") and (vim.v.lnum + 1) or vim.fn.line("$"))
    local foldclosed = vim.fn.foldclosed(vim.v.lnum)

    if foldlevel == 0 then
        return " "
    end
    if foldclosed ~= -1 and foldclosed == vim.v.lnum then
        return "▶"
    end
    if foldlevel > foldlevel_before then
        return "▽"
    end
    if foldlevel > foldlevel_after then
        return " " --"╰"
    end
    return " " --"╎"
end

statuscol.number = function(user_config)
    local text = ""
    local config = vim.tbl_extend("keep", user_config or {}, {
        colors = nil,
        mode = "normal"
    })

    if config.colors ~= nil and vim.islist(config.colors) == true then
        for rel_num, hl in ipairs(config.colors) do
            if (vim.v.relnum + 1) == rel_num then
                text = "%#" .. hl.colors .. "#"
                break
            end
        end
        if text == "" then
            text = "%#" .. config.colors[#config.colors] .. "#"
        end
    end

    if config.mode == "normal" then
        text = text .. vim.v.lnum
    elseif config.mode == "relative" then
        text = text .. vim.v.relnum
    elseif config.mode == "hybrid" then
        return vim.v.relnum == 0 and text .. vim.v.lnum or text .. vim.v.relnum
    end
    return text
end

statuscol.setHl = function()
    local colors = { "#352018", "#3e271d", "#472d22", "#503428", "#593b2d", "#634232", "#6c4a38", "#76513d", "#7f5942", "#896148" }
    for i, color in ipairs(colors) do
        vim.api.nvim_set_hl(0, "Gradient_" .. i, { fg = color })
    end
end

statuscol.border = function()
    if vim.v.relnum < 9 then
        return "%#Gradient_" .. (vim.v.lnum + 1) .. "#│"
    else
        return "%#Gradient_10#│"
    end
end

-- Signs function to display both git and diagnostic signs
statuscol.signs = function()
    local signs = get_signs()
    if #signs == 0 then
        return " "
    end

    local result = {}
    for _, sign in ipairs(signs) do
        table.insert(result, string.format("%%#%s#%s", sign.name, sign.sign))
    end
   return table.concat(result)
end

function statuscol.Statuscolumn()
    local text = ""
    statuscol.setHl()
    text = table.concat({
      statuscol.folds(),
      statuscol.signs(),
      statuscol.number({ mode = "hybrid" }),
      --statuscol.border(),
    })
    return text
end

return statuscol
