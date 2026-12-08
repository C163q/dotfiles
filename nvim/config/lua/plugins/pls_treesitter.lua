local config = require("core.config")
local treesitter_util = require("config.treesitter")
local event_presets = config.event_presets

local treesitter_config = vim.tbl_deep_extend("force", {
    -- Parser names from nvim-treesitter's supported languages list.
    languages = {
        -- stylua: ignore start
        "rust", "javascript", "c", "lua", "cmake", "cpp", "json", "markdown", "python", "regex",
        "yaml", "bash", "vim", "zig", "css", "html", "latex", "scss", "tsx", "vue", "go",
        -- stylua: ignore end
    },
    features = {
        indent = { enable = true, disable = {} },
        -- Use clangd's highlighting for C and C++.
        highlight = { enable = true, disable = { "c", "cpp" } },
        fold = { enable = true },
    },
}, config.treesitter or {})

return {
    -- https://github.com/nvim-treesitter/nvim-treesitter/tree/main
    -- The nvim-treesitter plugin provides
    --   functions for installing, updating, and removing tree-sitter parsers;
    --   a collection of queries for enabling tree-sitter features built into Neovim for these languages;
    --   a staging ground for treesitter-based features considered for upstreaming to Neovim.
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        branch = "main",
        build = ":TSUpdate",
        config = function()
            local treesitter = require("nvim-treesitter")
            treesitter_util.get_installed(true)

            local install = vim.tbl_filter(function(lang)
                return not treesitter_util.have(lang)
            end, treesitter_config.languages)
            if #install > 0 then
                treesitter.install(install, { summary = true }):await(function()
                    treesitter_util.get_installed(true)
                end)
            end

            local features = treesitter_config.features
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("ConfigTreesitter", { clear = true }),
                callback = function(arg)
                    local ft, lang = arg.match, vim.treesitter.language.get_lang(arg.match)
                    if not treesitter_util.have(ft) then
                        return
                    end

                    local function enabled(feat, query)
                        local f = features[feat] or {}
                        return f.enable ~= false
                            and not (type(f.disable) == "table" and vim.tbl_contains(f.disable, lang))
                            and treesitter_util.have(ft, query)
                    end

                    if enabled("highlight", "highlights") then
                        pcall(vim.treesitter.start, arg.buf)
                    end

                    if enabled("indent", "indents") then
                        vim.bo[arg.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end

                    if arg.buf == vim.api.nvim_get_current_buf() and enabled("fold", "folds") then
                        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                        vim.wo[0][0].foldmethod = "expr"
                    end
                end,
            })
        end,
    },

    -- https://github.com/nvim-treesitter/nvim-treesitter-context
    -- nvim-treesitter-context: Lightweight alternative to context.vim
    {
        "nvim-treesitter/nvim-treesitter-context",
        opts = {
            enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
            multiwindow = false, -- Enable multiwindow support.
            max_lines = 6, -- How many lines the window should span. Values <= 0 mean no limit.
            min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
            line_numbers = true,
            multiline_threshold = 3, -- Maximum number of lines to show for a single context
            trim_scope = "inner", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
            mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
            -- Separator between context and content. Should be a single character string, like '-'.
            -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
            separator = nil,
            zindex = 20, -- The Z-index of the context window
            on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
        },
        event = event_presets.start_edit,
    },

    -- https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    -- nvim-treesitter-textobjects: Syntax aware text-objects, select, move, swap, and peek support.
    -- **Reference**: configuration from [`Lazyvim`](https://www.lazyvim.org/plugins/treesitter)
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        event = "VeryLazy",
        init = function()
            -- Disable entire built-in ftplugin mappings to avoid conflicts.
            -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
            -- vim.g.no_plugin_maps = true

            -- Or, disable per filetype (add as you like)
            -- vim.g.no_python_maps = true
            -- vim.g.no_ruby_maps = true
            -- vim.g.no_rust_maps = true
            -- vim.g.no_go_maps = true
        end,
        opts = {
            move = {
                enable = true,
                set_jumps = true, -- whether to set jumps in the jumplist
                -- LazyVim extention to create buffer-local keymaps
                keys = {
                    goto_next_start = {
                        ["]f"] = "@function.outer",
                        ["]c"] = "@class.outer",
                        ["]a"] = "@parameter.inner",
                    },
                    goto_next_end = { ["]F"] = "@function.outer", ["]C"] = "@class.outer", ["]A"] = "@parameter.inner" },
                    goto_previous_start = {
                        ["[f"] = "@function.outer",
                        ["[c"] = "@class.outer",
                        ["[a"] = "@parameter.inner",
                    },
                    goto_previous_end = {
                        ["[F"] = "@function.outer",
                        ["[C"] = "@class.outer",
                        ["[A"] = "@parameter.inner",
                    },
                },
            },
        },
        config = function(_, opts)
            local TS = require("nvim-treesitter-textobjects")
            if not TS.setup then
                vim.notify("Please use `:Lazy` and update `nvim-treesitter`", vim.log.levels.WARN)
                return
            end
            TS.setup(opts)

            local function attach(buf)
                local ft = vim.bo[buf].filetype
                if not (vim.tbl_get(opts, "move", "enable") and treesitter_util.have(ft, "textobjects")) then
                    return
                end
                ---@type table<string, table<string, string>>
                local moves = vim.tbl_get(opts, "move", "keys") or {}

                for method, keymaps in pairs(moves) do
                    for key, query in pairs(keymaps) do
                        local queries = type(query) == "table" and query or { query }
                        local parts = {}
                        for _, q in ipairs(queries) do
                            local part = q:gsub("@", ""):gsub("%..*", "")
                            part = part:sub(1, 1):upper() .. part:sub(2)
                            table.insert(parts, part)
                        end
                        local desc = table.concat(parts, " or ")
                        desc = (key:sub(1, 1) == "[" and "Prev " or "Next ") .. desc
                        desc = desc .. (key:sub(2, 2) == key:sub(2, 2):upper() and " End" or " Start")
                        if not (vim.wo.diff and key:find("[cC]")) then
                            vim.keymap.set({ "n", "x", "o" }, key, function()
                                require("nvim-treesitter-textobjects.move")[method](query, "textobjects")
                            end, {
                                buffer = buf,
                                desc = desc,
                                silent = true,
                            })
                        end
                    end
                end
            end

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("lazyvim_treesitter_textobjects", { clear = true }),
                callback = function(ev)
                    attach(ev.buf)
                end,
            })
            vim.tbl_map(attach, vim.api.nvim_list_bufs())
        end,
    },
}
