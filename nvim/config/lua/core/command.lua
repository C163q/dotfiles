local config = require("core.config")

local function fix_compile_commands()
    vim.cmd('%s/"-ftree-loop-vectorize"/"-Rpass=loop-vectorize"/ge')
    vim.cmd('%s/"-flto=[0-9]*"/"-flto=auto"/ge')

    vim.cmd("w")
end

vim.api.nvim_create_user_command("CompileCommandsFix", fix_compile_commands, {})

vim.api.nvim_create_augroup("ConfigIrreplaceableWindows", { clear = true })
-- make windows impossible to be replaced
vim.api.nvim_create_autocmd("BufWinEnter", {
    group = "ConfigIrreplaceableWindows",
    pattern = "*",
    callback = function()
        local windows = config.irreplaceable_windows
        if
            vim.list_contains(windows.buftypes, vim.bo.buftype)
            or vim.list_contains(windows.filetypes, vim.bo.filetype)
        then
            vim.wo.winfixbuf = true
        end
    end,
})

vim.api.nvim_create_augroup("ConfigWinEasyExitBufType", { clear = true })
-- make windows easy to exit
vim.api.nvim_create_autocmd("FileType", {
    group = "ConfigWinEasyExitBufType",
    pattern = "*",
    callback = function(event)
        local options = vim.bo[event.buf]
        local windows = config.easy_exit_windows
        if
            vim.list_contains(windows.buftypes, options.buftype)
            or vim.list_contains(windows.filetypes, options.filetype)
        then
            local map_opts = { buffer = event.buf, desc = "Close window" }
            vim.keymap.set("n", "<Esc>", "<Cmd>close<CR>", map_opts)
            vim.keymap.set("", "q", "<Cmd>close<CR>", map_opts)
        end
    end,
})

-- Highlight trailing whitespace.
-- inspired by [trim.nvim](https://github.com/cappyzawa/trim.nvim)
if config.trailing_whitespace_highlight.enable then
    local whitespace = config.trailing_whitespace_highlight
    local group = "ConfigTrailingWhitespace"
    local namespace = vim.api.nvim_create_namespace(group)
    local pattern = vim.regex([[\s\+$]])

    -- A plugin can change buffer options with autocommands disabled.
    -- Check the buffer being drawn and keep marks only for this redraw.
    vim.api.nvim_set_decoration_provider(namespace, {
        on_win = function(_, _, buf)
            local options = vim.bo[buf]
            return options.buftype == "" and not vim.list_contains(whitespace.disabled_filetypes, options.filetype)
        end,
        on_range = function(_, _, buf, start_row, start_col, end_row, end_col)
            -- The end position is exclusive. A nonzero column includes part of the last line.
            local stop = end_col == 0 and end_row or end_row + 1
            local lines = vim.api.nvim_buf_get_lines(buf, start_row, stop, false)
            for i, line in ipairs(lines) do
                local row = start_row + i - 1
                local first, last = pattern:match_str(line)
                if first then
                    first = row == start_row and math.max(first, start_col) or first
                    last = row == end_row and math.min(last, end_col) or last
                    if first < last then
                        vim.api.nvim_buf_set_extmark(buf, namespace, row, first, {
                            end_col = last,
                            hl_group = group,
                            priority = vim.hl.priorities.user,
                            ephemeral = true,
                        })
                    end
                end
            end
        end,
    })

    local function set_highlight()
        vim.api.nvim_set_hl(0, group, {
            bg = whitespace.highlight_color,
            ctermbg = whitespace.highlight_cterm_color,
        })
    end
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("ConfigTrailingWhitespaceHighlight", { clear = true }),
        callback = set_highlight,
    })
    set_highlight()
end
