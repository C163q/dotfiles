local config = require("core.config")
local event_presets = config.event_presets

return {

    -- https://github.com/numToStr/Comment.nvim
    -- // Comment.nvim: Smart and Powerful commenting plugin for neovim
    {
        "numToStr/Comment.nvim",
        event = event_presets.start_edit,
        opts = {
            -- add any options here
        },
    },

    -- https://github.com/folke/ts-comments.nvim
    -- ts-comments.nvim: Tiny plugin to enhance Neovim's native comments.
    {
        "folke/ts-comments.nvim",
        opts = {},
        event = "VeryLazy",
    },

    -- https://github.com/catgoose/nvim-colorizer.lua
    -- NvChad/nvim-colorizer.lua has moved, supports custom colors. Now being maintained
    -- https://www.reddit.com/r/neovim/comments/1hjjhvb/nvchadnvimcolorizerlua_has_moved_supports_custom/
    -- colorizer.lua: A high-performance color highlighter for Neovim which has no external dependencies! Written in performant Luajit.
    {
        "catgoose/nvim-colorizer.lua",
        event = event_presets.start_edit,
        opts = { -- set to setup table
        },
    },

    -- https://github.com/kevinhwang91/nvim-ufo
    -- nvim-ufo: The goal of nvim-ufo is to make Neovim's fold look modern and keep high performance.
    {
        "kevinhwang91/nvim-ufo",
        event = "VeryLazy",
        dependencies = { "kevinhwang91/promise-async" },
        config = function()
            local ignored = vim.tbl_deep_extend("force", {
                filetypes = { "neo-tree", "notify", "snacks_dashboard" },
                buftypes = {},
            }, config.ufo_plugin_ignore or {})

            local function ignored_buffer(filetype, buftype)
                return vim.list_contains(ignored.filetypes, filetype) or vim.list_contains(ignored.buftypes, buftype)
            end

            local handler = function(virtText, lnum, endLnum, width, truncate)
                local newVirtText = {}
                local suffix = (" 󰁂 %d "):format(endLnum - lnum)
                local sufWidth = vim.fn.strdisplaywidth(suffix)
                local targetWidth = width - sufWidth
                local curWidth = 0
                for _, chunk in ipairs(virtText) do
                    local chunkText = chunk[1]
                    local chunkWidth = vim.fn.strdisplaywidth(chunkText)
                    if targetWidth > curWidth + chunkWidth then
                        table.insert(newVirtText, chunk)
                    else
                        chunkText = truncate(chunkText, targetWidth - curWidth)
                        local hlGroup = chunk[2]
                        table.insert(newVirtText, { chunkText, hlGroup })
                        chunkWidth = vim.fn.strdisplaywidth(chunkText)
                        -- str width returned from truncate() may less than 2nd argument, need padding
                        if curWidth + chunkWidth < targetWidth then
                            suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
                        end
                        break
                    end
                    curWidth = curWidth + chunkWidth
                end
                table.insert(newVirtText, { suffix, "MoreMsg" })
                return newVirtText
            end

            require("ufo").setup({
                fold_virt_text_handler = handler,
                provider_selector = function(_, filetype, buftype)
                    if ignored_buffer(filetype, buftype) then
                        return ""
                    end
                end,
            })

            local function hide_folds(win)
                local buf = vim.api.nvim_win_get_buf(win)
                if ignored_buffer(vim.bo[buf].filetype, vim.bo[buf].buftype) then
                    vim.wo[win][0].foldenable = false
                    vim.wo[win][0].foldcolumn = "0"
                end
            end

            vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
                group = vim.api.nvim_create_augroup("ConfigUfoWindows", { clear = true }),
                callback = function(event)
                    for _, win in ipairs(vim.fn.win_findbuf(event.buf)) do
                        hide_folds(win)
                    end
                end,
            })
            for _, win in ipairs(vim.api.nvim_list_wins()) do
                hide_folds(win)
            end
        end,
    },

    -- https://github.com/folke/flash.nvim
    -- flash.nvim: flash.nvim lets you navigate your code with search labels,
    -- enhanced character motions, and Treesitter integration.
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        config = function()
            require("flash").setup({})

            -- This can't be setup in `keys` because we want to override the default `f` and `F` mappings.
            vim.keymap.set({ "n", "x", "o" }, "f", function()
                require("flash").jump()
            end, { desc = "Flash", noremap = true })

            vim.keymap.set({ "n", "x", "o" }, "F", function()
                require("flash").treesitter()
            end, { desc = "Flash Treesitter", noremap = true })
        end,
        keys = {
            {
                "r",
                mode = "o",
                function()
                    require("flash").remote()
                end,
                desc = "Remote Flash",
            },
            {
                "R",
                mode = { "o", "x" },
                function()
                    require("flash").treesitter_search()
                end,
                desc = "Treesitter Search",
            },
            {
                "<c-s>",
                mode = { "c" },
                function()
                    require("flash").toggle()
                end,
                desc = "Toggle Flash Search",
            },
        },
    },

    -- https://github.com/bullets-vim/bullets.vim
    -- Bullets.vim: Bullets.vim is a Vim plugin for automated bullet lists.
    {
        "bullets-vim/bullets.vim",
        event = event_presets.start_edit,
        init = function()
            -- Note: <CR> for new line with the same bullet, <C-CR> for new line without bullet
            vim.g.bullets_enabled_file_types = {
                "markdown",
                "text",
                "gitcommit",
            }
            vim.g.bullets_delete_last_bullet_if_empty = 2
        end,
    },

    -- https://github.com/MagicDuck/grug-far.nvim
    -- grug-far.nvim: Find And Replace plugin for neovim
    {
        "MagicDuck/grug-far.nvim",
        -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
        -- additional lazy config to defer loading is not really needed...
        opts = {
            -- options, see Configuration section below
            -- there are no required options atm

            --[[
            -- shortcuts for the actions you see at the top of the buffer
            -- set to '' or false to unset. Mappings with no normal mode value will be removed from the help header
            -- you can specify either a string which is then used as the mapping for both normal and insert mode
            -- or you can specify a table of the form { [mode] = <lhs> } (e.g. { i = '<C-enter>', n = '<localleader>gr'})
            -- it is recommended to use <localleader> though as that is more vim-ish
            -- see https://learnvimscriptthehardway.stevelosh.com/chapters/11.html#local-leader
            keymaps = {
                replace = { n = '<localleader>r' },
                -- ...
            },
            --]]
        },
        keys = {
            {
                "<Leader>sr",
                ":GrugFar<CR>",
                mode = { "n", "v" },
                desc = "Search and Replace",
                noremap = true,
            },
            {
                "<Leader>sR",
                ":GrugFarWithin<CR>",
                mode = "v",
                desc = "Replace within selection",
                noremap = true,
            },
        },
    },

    -- https://github.com/windwp/nvim-ts-autotag
    -- nvim-ts-autotag: Use treesitter to autoclose and autorename html tag
    {
        "windwp/nvim-ts-autotag",
        opts = {},
        event = event_presets.start_edit,
    },

    -- https://github.com/Fau818/fade.nvim
    -- fade.nvim: Faded text that keeps its syntax colors.
    {
        "Fau818/fade.nvim",
        event = { "LspAttach", "InsertEnter" }, -- `unused` needs a server, `ghost` needs insert mode
        opts = {
            unused = {
                alpha = 0.65, -- share of the original color kept; lower fades further
                hide = { underline = false, virtual_text = false, signs = false }, -- handlers to skip
            },
            ghost = {
                alpha = 0.55,
            },
        },

        dependencies = {
            { "zbirenbaum/copilot.lua", optional = true },
            { "Saghen/blink.cmp", optional = true },
        },
    },

    -- https://github.com/folke/todo-comments.nvim
    -- todo-comments.nvim: todo-comments is a lua plugin for Neovim >= 0.8.0 to highlight and
    -- search for todo comments like `TODO`, `HACK`, `BUG` in your code base.
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {}
    },
}
