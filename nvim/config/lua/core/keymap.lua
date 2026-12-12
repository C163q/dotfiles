local config = require("core.config")
vim.g.mapleader = config.mapleader
vim.g.maplocalleader = "\\"

local mapleader_compat = config.mapleader_compat

if mapleader_compat.enable then
    vim.keymap.set("", mapleader_compat.value, "<Leader>", {
        remap = true,
        desc = "Leader Compat",
    })
end

-- Undo when press Ctrl+Z
vim.keymap.set("", "<C-z>", "<Undo>", {
    noremap = true,
    desc = "Undo",
})

vim.keymap.set("i", "<C-z>", "<Esc><Undo>a", {
    noremap = true,
    desc = "Undo",
})

-- Use Ctrl+Shift+V instead of Ctrl+V
vim.keymap.set("n", "<C-S-v>", "<C-V>", {
    noremap = true,
    desc = "Paste",
})

--[[
-- Function to move the cursor by a specified number of lines
local function move_cursor_linewise(offset)
    if offset == 0 then
        return
    end
    if offset < 0 then
        offset = -offset
        vim.api.nvim_feedkeys(tostring(offset) .. "k", "n", false)
        return
    end
    vim.api.nvim_feedkeys(tostring(offset) .. "j", "n", false)
end
--]]

-- Go Up 5 lines when press Ctrl+Up
vim.keymap.set({ "n", "i", "v" }, "<C-Up>", "<Up><Up><Up><Up><Up>", {
    noremap = true,
    desc = "Go 5 lines up",
})

-- Go Down 5 lines when press Ctrl+Down
vim.keymap.set({ "n", "i", "v" }, "<C-Down>", "<Down><Down><Down><Down><Down>", {
    noremap = true,
    desc = "Go 5 lines down",
})

-- Change Windows when press shift+W
vim.keymap.set("n", "<S-W>", "<C-W>w", {
    noremap = true,
    desc = "Go to next window",
})

-- Go to the start of the LINE when press ctrl+shift+Left
vim.keymap.set("", "<C-S-Left>", "0", {
    noremap = true,
    desc = "Go to beginning of the line",
})

vim.keymap.set("i", "<C-S-Left>", "<Esc>0i", {
    noremap = true,
    desc = "Go to beginning of the line",
})

-- Go to the end of the LINE when press ctrl+shift+Right
vim.keymap.set("", "<C-S-Right>", "$", {
    noremap = true,
    desc = "Go to end of the line",
})

vim.keymap.set("i", "<C-S-Right>", "<Esc>$a", {
    noremap = true,
    desc = "Go te end of the line",
})

-- remap function of <S-Up> and <S-Down>
vim.keymap.set({ "n", "i", "v" }, "<C-S-Up>", "<PageUp>", {
    noremap = true,
    desc = "PageUp",
})

vim.keymap.set({ "n", "i", "v" }, "<C-S-Down>", "<PageDown>", {
    noremap = true,
    desc = "PageDown",
})

-- <S-Up> and <S-Down> for scroll up or scroll down
vim.keymap.set("", "<S-Up>", "5<C-y>", {
    noremap = true,
    desc = "Scroll up",
})

vim.keymap.set("", "<S-Down>", "5<C-e>", {
    noremap = true,
    desc = "Scroll down",
})

vim.keymap.set("i", "<S-Up>", "<Esc>5<C-y>", {
    noremap = true,
    desc = "Scroll up",
})

vim.keymap.set("i", "<S-Down>", "<Esc>5<C-e>", {
    noremap = true,
    desc = "Scroll down",
})

-- Move selected lines in VISUAL mode when press Shift+J or Shift+K
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
    noremap = true,
    desc = "Move selected lines down",
})

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
    noremap = true,
    desc = "Move selected lines up",
})

-- Same as yank in visual mode when press ctrl+C
vim.keymap.set("v", "<C-c>", "y", {
    noremap = true,
    desc = "Copy",
})

-- Same as yank a line in normal mode when press ctrl+C
vim.keymap.set("n", "<C-c>", "0Y$", {
    noremap = true,
    desc = "Copy current line",
})

-- Same as yank a line in insert mode when press ctrl+C
vim.keymap.set("i", "<C-c>", "<Esc>0Y$a", {
    noremap = true,
    desc = "Copy current line",
})

-- Same as cut in visual mode when press ctrl+X
vim.keymap.set("v", "<C-x>", "d", {
    noremap = true,
    desc = "Cut",
})

-- Same as cut a line in normal mode when press ctrl+X
vim.keymap.set("n", "<C-x>", "dd", {
    noremap = true,
    desc = "Cut current line",
})

-- Same as cut a line in insert mode when press ctrl+X
vim.keymap.set("i", "<C-x>", "<Esc>dda", {
    noremap = true,
    desc = "Cut current line",
})

-- Redo when press ctrl+R
vim.keymap.set("", "<C-r>", "<Cmd>redo<CR>", {
    silent = true,
    noremap = true,
    desc = "Redo",
})

vim.keymap.set("i", "<C-r>", "<Esc><Cmd>redo<CR>i", {
    silent = true,
    noremap = true,
    desc = "Redo",
})

-- exit terminal mode to normal mode when press <ESC>
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {
    noremap = true,
    desc = "Exit terminal mode",
})

-- Press Ctrl+Backslash and ESC to send ESC to terminal
vim.keymap.set("t", "<C-\\><Esc>", "<Esc>", {
    noremap = true,
    desc = "Send ESC to terminal",
})

-- exit insert mode when press Alt+Space
vim.keymap.set("i", "<M-Space>", "<Esc>", {
    noremap = true,
    desc = "Exit insert mode",
})

vim.keymap.set("", "<Leader>vv", function()
    vim.cmd("Inspect")
end, { noremap = true, desc = "Inspect" })

vim.keymap.set("", "<Leader>vp", "<Cmd>echo expand('%:p')<CR>", { noremap = true, desc = "Show full path" })

local function relative_to_cwd(path)
    local dir = vim.fs.normalize(vim.fn.getcwd(), { expand_env = false })
    local target = vim.fs.normalize(path, { expand_env = false })
    local up = ""
    while true do
        local prefix = dir:gsub("/$", "") .. "/"
        if vim.startswith(target, prefix) then
            return up .. target:sub(#prefix + 1)
        end
        local parent = vim.fs.dirname(dir)
        if parent == dir or not parent then
            return path
        end
        dir = parent
        up = up .. "../"
    end
end

local function copy_file_path(relative)
    local path = vim.api.nvim_buf_get_name(0)
    if path == "" or vim.bo.buftype ~= "" then
        vim.notify("Current buffer has no file path", vim.log.levels.WARN)
        return
    end
    vim.fn.setreg("+", relative and relative_to_cwd(path) or path, "v")
end

vim.keymap.set("n", "<Leader>vr", function()
    copy_file_path(true)
end, { desc = "Copy relative file path" })

vim.keymap.set("n", "<Leader>vc", function()
    copy_file_path(false)
end, { desc = "Copy absolute file path" })

vim.keymap.set("", "<Leader>vh", "<Cmd>nohl<CR>", { noremap = true, desc = "Clear highlight" })

--[[
-- switch window with keypad Up Down Left Right
vim.keymap.set("n", "<kUp>", "<C-w><Up>", {
    noremap = true,
})

vim.keymap.set("n", "<kDown>", "<C-w><Down>", {
    noremap = true,
})

vim.keymap.set("n", "<kLeft>", "<C-w><Left>", {
    noremap = true,
})

vim.keymap.set("n", "<kRight>", "<C-w><Right>", {
    noremap = true,
})
--]]

vim.keymap.set("", "<Leader>tn", "<Cmd>tabnew<CR>", {
    noremap = true,
    desc = "Open a new tab",
})

vim.keymap.set("", "<Leader>tN", function()
    local file = vim.fn.input("Path to new file: ", vim.fn.getcwd() .. "/", "file")
    vim.cmd("tabnew " .. file)
end, {
    noremap = true,
    desc = "Open a new tab with specified file",
})

vim.keymap.set("", "<Leader>tc", "<Cmd>tabclose<CR>", {
    noremap = true,
    desc = "Close current tab",
})

vim.keymap.set("", "<Leader>th", "<Cmd>tabprevious<CR>", {
    noremap = true,
    desc = "Go to prev tab",
})

vim.keymap.set("", "<Leader>tl", "<Cmd>tabnext<CR>", {
    noremap = true,
    desc = "Go to next tab",
})

vim.keymap.set("", "<Leader>vi", function()
    local indent = tonumber(vim.fn.input("Indent: "))
    if indent == nil then
        indent = 4
    else
        indent = math.floor(indent)
    end
    vim.opt.tabstop = indent
    vim.opt.shiftwidth = indent
end, {
    noremap = true,
    desc = "Set indent width",
})

vim.keymap.set("n", "<Leader>lr", function()
    vim.lsp.buf.rename()
end, {
    noremap = true,
    desc = "LSP rename",
})

vim.keymap.set({ "n", "x" }, "<Leader>la", function()
    vim.lsp.buf.code_action({ apply = false })
end, {
    noremap = true,
    desc = "LSP code action",
})

vim.keymap.set({ "n" }, "<M-h>", "<C-w><", {
    noremap = true,
    desc = "Decrease window width",
})

vim.keymap.set({ "n" }, "<M-l>", "<C-w>>", {
    noremap = true,
    desc = "Increase window width",
})

vim.keymap.set({ "n" }, "<M-j>", "<C-w>-", {
    noremap = true,
    desc = "Decrease window height",
})

vim.keymap.set({ "n" }, "<M-k>", "<C-w>+", {
    noremap = true,
    desc = "Increase window height",
})

vim.keymap.set({ "n" }, "<M-Left>", "<C-w><Left>", {
    noremap = true,
    desc = "Move to left window",
})

vim.keymap.set({ "n" }, "<M-Right>", "<C-w><Right>", {
    noremap = true,
    desc = "Move to right window",
})

vim.keymap.set({ "n" }, "<M-Up>", "<C-w><Up>", {
    noremap = true,
    desc = "Move to upper window",
})

vim.keymap.set({ "n" }, "<M-Down>", "<C-w><Down>", {
    noremap = true,
    desc = "Move to lower window",
})

-- :h multicursor
vim.keymap.set("n", "<leader>vm", function()
    local ns = vim.api.nvim_create_namespace("nvim.multicursor")
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = "Clear multicursors" })
