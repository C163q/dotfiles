return {
    -- Editor options
    relative_line_number = true,
    mapleader = " ",
    mapleader_compat = { -- additional keys that can be used as mapleader
        enable = true,
        value = ",",
    },
    search_ignore_case = false,
    trailing_whitespace_highlight = {
        enable = true,
        highlight_color = "#800000",
        highlight_cterm_color = "red",
        -- toggleterm's vim.bo.buftype is empty when opening for the first time,
        -- and then changes to "terminal".
        disabled_filetypes = { "toggleterm", "snacks_dashboard" },
    },
    undo_file = true, -- https://neovim.io/doc/user/options.html#'undofile'
    undo_levels = 2000, -- https://neovim.io/doc/user/options.html#'undolevels'

    -- Buffer and window options
    irreplaceable_windows = { -- These windows will not be replaced.
        filetypes = { "neo-tree", "dap-float" },
        buftypes = { "terminal", "quickfix" },
    },
    easy_exit_windows = { -- These windows can be easily exited by pressing "q" or "<ESC>".
        filetypes = { "Trans", "snipe-menu" },
        buftypes = { "quickfix" },
    },

    -- Options shared by several plugin specs.
    copilot = {
        enable = true,
        enable_auto_completion = true, -- for blink.cmp
        -- Since it is async, error may occur when the original content is changed.
        -- I recommend to disable it if you don't need it.
        enable_nes = false,
        enable_immediate_suggestions = false,
    },
    navic = {
        separator = "  ", -- separator for navic component
    },
    sidekick = {
        nes_enabled = false,
        nes_apply_keymap = "<C-,>",
    },
    treesitter = {
        -- Languages to install parsers for.
        -- See [supported languages](https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md)
        -- for a complete list of supported languages.
        languages = {
            -- stylua: ignore start
            "rust", "javascript", "c", "lua", "cmake", "cpp", "json", "markdown", "python", "regex",
            "yaml", "bash", "vim", "zig", "css", "html", "latex", "scss", "tsx", "vue", "go",
            -- stylua: ignore end
        },
        features = {
            indent = {
                enable = true,
                disable = {},
            },
            highlight = {
                enable = true,
                -- Use clangd's highlighting for C and C++.
                disable = { "c", "cpp" },
            },
            fold = {
                enable = true,
            },
        },
    },

    -- Language servers
    lsp_list = {
        "lua_ls",
        "clangd",
        "basedpyright",
        "asm_lsp",
        "neocmake",
        "rust-analyzer",
        "gopls",
        "zls",
    },
    lsp_skip_enable = {
        "rust-analyzer", -- This is enabled by rustaceanvim, so we skip it here to avoid conflicts.
    },

    -- Shared presets
    event_presets = {
        start_edit = { "BufReadPost", "BufNewFile", "BufWritePre" },
        start_insert = { "InsertEnter" },
        load_ai = { "InsertEnter" },
    },
    icon = {
        diagnostics = {
            warn = "",
            error = "",
            info = "",
            hint = "󰌶",
        },
        git_status = {
            added = "", -- or "✚", but this is redundant info if you use git_status_colors on the name
            modified = "", -- or "", but this is redundant info if you use git_status_colors on the name
            deleted = "✖", -- this can only be used in the git_status source
            renamed = "󰁕", -- this can only be used in the git_status source
            -- Status type
            untracked = "",
            ignored = "",
            unstaged = "󰄱",
            staged = "",
            conflict = "",
        },
        keys = {
            Up = "↑ ",
            Down = "↓ ",
            Left = "← ",
            Right = "→ ",
            C = "󰘴 ",
            M = "󰘳 ",
            S = "󰘶 ",
            CR = "󰌑 ",
            Esc = "󱊷 ",
            ScrollWheelDown = "󱕐 ",
            ScrollWheelUp = "󱕑 ",
            NL = "󰼧",
            BS = "󰌍 ",
            Space = "󱁐 ",
            Tab = "󰌒 ",
        },
    },
}
