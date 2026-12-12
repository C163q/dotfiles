local config = require("core.config")
local event_presets = config.event_presets
local copilot_config = config.copilot

return {
    -- https://github.com/zbirenbaum/copilot.lua
    -- copilot.lua: This plugin is the pure lua replacement for github/copilot.vim.
    {
        "zbirenbaum/copilot.lua",
        dependencies = {
            {
                "copilotlsp-nvim/copilot-lsp",
                enabled = copilot_config.enable_nes,
                init = function()
                    vim.g.copilot_nes_debounce = 500
                end,
            },
        },
        event = event_presets.load_ai,
        cmd = "Copilot",
        config = function()
            local enable_nes = copilot_config.enable_nes
            local enable_suggestions = copilot_config.enable_immediate_suggestions
            require("copilot").setup({
                nes = {
                    enabled = enable_nes,
                    keymap = {
                        accept_and_goto = false,
                        accept = false,
                        dismiss = false,
                    },
                },
                suggestion = { enabled = enable_suggestions },
                panel = { enabled = false },
                filetypes = {
                    markdown = false,
                    help = false,
                    text = false,
                    conf = false,
                },
                copilot_model = "",
                disable_limit_reached_message = true, -- Set to `true` to suppress completion limit reached popup
            })

            if enable_nes then
                local nes_api = require("copilot.nes.api")
                local function accept_suggestion()
                    if nes_api.nes_apply_pending_nes() then
                        nes_api.nes_walk_cursor_end_edit()
                    end
                end

                vim.keymap.set("n", "<Tab>", function()
                    if not vim.b.nes_state then
                        return "<C-i>"
                    end
                    if not nes_api.nes_walk_cursor_start_edit() then
                        accept_suggestion()
                    end
                    return ""
                end, { expr = true, desc = "Jump to or accept Copilot NES suggestion" })
                vim.keymap.set("n", "<Leader>zz", accept_suggestion, { desc = "Accept Copilot NES suggestion" })
                vim.keymap.set({ "n", "i" }, "<C-p>", accept_suggestion, { desc = "Accept Copilot NES suggestion" })
                vim.keymap.set("n", "<Leader>zx", nes_api.nes_clear, { desc = "Dismiss Copilot NES suggestion" })
            end
        end,
        keys = {
            { "<Leader>ad", "<Cmd>Copilot disable<CR>", desc = "Disable Copilot", noremap = true },
            { "<Leader>ae", "<Cmd>Copilot enable<CR>", desc = "Enable Copilot", noremap = true },
        },
        enabled = copilot_config.enable,
    },

    -- https://github.com/fang2hou/blink-copilot
    -- blink-copilot: Configurable GitHub Copilot blink.cmp source
    {
        "fang2hou/blink-copilot",
        dependencies = { "zbirenbaum/copilot.lua" },
        event = event_presets.load_ai,
        opts = {
            auto_refresh = {
                backward = true,
                forward = true,
            },
        },
        enabled = copilot_config.enable and copilot_config.enable_auto_completion,
    },

    -- https://github.com/AndreM222/copilot-lualine
    -- copilot-lualine: Component for lualine with the purpose of recieving and previewing status of copilot.lua
    {
        "AndreM222/copilot-lualine",
        dependencies = {
            "nvim-lualine/lualine.nvim",
        },
        event = event_presets.load_ai,
        enabled = copilot_config.enable,
    },
}
