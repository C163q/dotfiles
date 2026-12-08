local defaults = require("core.config_defaults")
local path = vim.fs.joinpath(vim.fn.stdpath("config"), "config.local.lua")

local stat, stat_error, stat_code = vim.uv.fs_stat(path)
if not stat then
    if stat_code == "ENOENT" then
        return defaults
    end
    error(stat_error, 0)
end

local overrides = dofile(path)
if type(overrides) ~= "table" then
    error(path .. " must return a table", 0)
end

return vim.tbl_deep_extend("force", defaults, overrides)
