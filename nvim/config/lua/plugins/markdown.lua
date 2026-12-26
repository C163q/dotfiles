local browser = require("core.config").browser or ""

return {
    -- https://github.com/MeanderingProgrammer/render-markdown.nvim
    -- render-markdown.nvim: Plugin to improve viewing Markdown files in Neovim
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown" },
        dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.nvim" }, -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            file_types = { "markdown" },
        },
        version = "*",
    },

    --[[
    -- https://github.com/iamcco/markdown-preview.nvim
    -- markdown-preview.nvim: Markdown Preview for (Neo)vim
    {
        "iamcco/markdown-preview.nvim",
        -- Start the preview
        -- :MarkdownPreview
        -- Stop the preview
        -- :MarkdownPreviewStop
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        build = "cd app && yarn install",
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
            vim.g.mkdp_browser = browser
        end,
        ft = { "markdown" },
    },
    --]]

    -- https://github.com/brianhuster/live-preview.nvim
    -- live-preview.nvim: A Live Preview Plugin for Neovim that allows you to view Markdown,
    -- HTML (along with CSS, JavaScript), AsciiDoc, SVG files in a web browser with live updates.
    {
        "brianhuster/live-preview.nvim",
        cmd = "LivePreview",
        config = function()
            require("livepreview.config").set({
                browser = browser ~= "" and browser or "default",
                picker = "vim.ui.select", -- Uses Snacks Picker.
            })
        end,
    },

    -- https://github.com/tadmccorkle/markdown.nvim
    -- markdown.nvim: Tools for working with markdown files in Neovim.
    {
        "tadmccorkle/markdown.nvim",
        ft = "markdown",
        opts = {
            mappings = {
                link_follow = "gd",
                inline_surround_toggle = false,
                inline_surround_toggle_line = false,
                inline_surround_delete = false,
                inline_surround_change = false,
                link_add = false,
                go_curr_heading = false,
                go_parent_heading = false,
                go_next_heading = false,
                go_prev_heading = false,
            },
            link = {
                paste = { enable = false },
            },
            hooks = {
                follow_link = function(opts, fallback)
                    if opts.kind == "path" and opts.path_type == "missing" and opts.is_markdown then
                        vim.cmd.edit(vim.fn.fnameescape(opts.path))
                        return
                    end
                    fallback()
                end,
            },
        },
    },
}
