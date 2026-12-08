local config = require("core.config")
local filter = vim.tbl_deep_extend("force", {
    filetypes = { "neo-tree", "checkhealth", "grug-far", "grug-far-history", "sidekick_terminal" },
    buftypes = { "terminal", "quickfix" },
}, config.bufferline_filter or {})
local icons = vim.tbl_extend("force", {
    error = " ",
    warn = " ",
    info = " ",
}, config.icon.bufferline or {})

return {
    -- https://github.com/akinsho/bufferline.nvim
    -- bufferline.nvim: A snazzy buffer line (with tabpage integration) for Neovim built using lua.
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin" },
        event = "VeryLazy",
        opts = function()
            return {
                options = {
                    close_command = "bdelete! %d",
                    hover = {
                        enabled = true,
                        delay = 100,
                        reveal = { "close" },
                    },
                    indicator = {
                        style = "underline",
                        icon = "_",
                    },
                    pick = {
                        alphabet = "1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
                    },
                    diagnostics = "nvim_lsp",
                    diagnostics_indicator = function(_, _, diagnostics)
                        local parts = {}
                        for _, severity in ipairs({ "error", "warning", "info", "hint", "other" }) do
                            if diagnostics[severity] then
                                local icon = severity == "warning" and icons.warn or icons[severity] or icons.info
                                parts[#parts + 1] = diagnostics[severity] .. icon
                            end
                        end
                        return table.concat(parts)
                    end,
                    -- Leave room for sidebars.
                    offsets = {
                        {
                            filetype = "neo-tree",
                            text = "File Explorer",
                            highlight = "Directory",
                            text_align = "center",
                        },
                        {
                            filetype = "sidekick_terminal",
                            text = "Agent CLI",
                            highlight = "Directory",
                            text_align = "center",
                        },
                    },
                    -- filter out filetypes you don't want to see
                    custom_filter = function(buf)
                        local options = vim.bo[buf]
                        return not (
                            vim.list_contains(filter.buftypes, options.buftype)
                            or vim.list_contains(filter.filetypes, options.filetype)
                        )
                    end,
                },
                highlights = require("catppuccin.special.bufferline").get_theme(),
            }
        end,
        keys = {
            -- Go to Next BufferLine when press ctrl+N
            -- Go to Prev BufferLine when press ctrl+B
            {
                "<C-h>",
                function()
                    vim.cmd("BufferLineCyclePrev")
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLineCyclePrev",
            },
            {
                "<C-l>",
                function()
                    vim.cmd("BufferLineCycleNext")
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLineCycleNext",
            },
            {

                "<C-h>",
                "<Esc>:BufferLineCyclePrev<CR>i",
                mode = "i",
                noremap = true,
                desc = "BufferLineCyclePrev",
            },
            {
                "<C-l>",
                "<Esc>:BufferLineCycleNext<CR>i",
                mode = "i",
                noremap = true,
                desc = "BufferLineCycleNext",
            },
            -- BufferLine Pick when press <Leader>B
            -- BufferLine Pick Close when press <Leader>N
            {
                "<Leader>bb",
                function()
                    vim.cmd("BufferLinePick")
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "Pick tab at BufferLine",
            },
            {
                "<Leader>bc",
                function()
                    vim.cmd("BufferLinePickClose")
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "Close tab at BufferLine",
            },
            {
                -- BufferLine Pin current file when press <Leader>P
                "<Leader>bp",
                function()
                    vim.cmd("BufferLineTogglePin")
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "Pin current window at BufferLine",
            },
            {
                -- Close current tab when press <Leader>C
                "<Leader>c",
                function()
                    local buffer_id = vim.fn.bufnr()
                    if buffer_id then
                        vim.cmd("BufferLineCyclePrev")
                        vim.cmd("bdelete " .. buffer_id)
                    end
                end,
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "Close current window",
            },
            {
                -- BufferLineMovePrev
                "<Leader>[",
                "<Cmd>BufferLineMovePrev<CR>",
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLine move prev",
            },
            {
                -- BufferLineMovePrev
                "<C-J>",
                "<Cmd>BufferLineMovePrev<CR>",
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLine move prev",
            },
            {
                -- BufferLineMoveNext
                "<Leader>]",
                "<Cmd>BufferLineMoveNext<CR>",
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLine move next",
            },
            {
                -- BufferLineMoveNext
                "<C-K>",
                "<Cmd>BufferLineMoveNext<CR>",
                mode = { "n", "v", "o" },
                noremap = true,
                desc = "BufferLine move next",
            },
            --[[
            local bufferline = require("bufferline")
            -- Test
            vim.keymap.set("", "<Leader>v", function()
                -- bufferline.exec(1, function(buf, visible_buffers)
                --     vim.cmd('bdelete'..buf.id)
                -- end)
                end, {
                noremap = true,
                desc = "Test",
            })
            --]]
        },
    },
}
