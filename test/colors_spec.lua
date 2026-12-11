local t = require "test.testutil"
dofile "test/setup.lua"

local function highlight(name, link)
    return vim.api.nvim_get_hl(0, { name = name, link = link or false })
end

t.describe("ilyasyoy-mono colorscheme", function()
    local original_background

    t.before_each(function()
        original_background = vim.o.background
        vim.cmd "highlight clear"
        vim.g.colors_name = nil
    end)

    t.after_each(function()
        vim.o.background = original_background
        vim.g.colors_name = nil
    end)

    t.it("loads the dark palette through the colorscheme command", function()
        vim.o.background = "dark"
        vim.cmd.colorscheme "ilyasyoy-mono"

        local normal = highlight "Normal"
        t.eq("ilyasyoy-mono", vim.g.colors_name)
        t.eq(0x000000, normal.bg)
        t.eq(0xDADADA, normal.fg)
        t.eq(true, vim.o.termguicolors)
    end)

    t.it("loads the light palette through the same colorscheme", function()
        vim.o.background = "light"
        vim.cmd.colorscheme "ilyasyoy-mono"

        local normal = highlight "Normal"
        t.eq("ilyasyoy-mono", vim.g.colors_name)
        t.eq(0xEEEEEE, normal.bg)
        t.eq(0x000000, normal.fg)
    end)

    t.it("defines core and plugin integration groups", function()
        vim.o.background = "dark"
        vim.cmd.colorscheme "ilyasyoy-mono"

        t.neq(nil, highlight("DiagnosticError").fg)
        t.neq(nil, highlight("FzfLuaNormal").fg)
        t.eq("Function", highlight("@function", true).link)
    end)
end)
