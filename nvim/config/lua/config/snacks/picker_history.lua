local M = {}
local history_source = "picker_history"

function M.open()
    -- Snacks keeps one resume state per source for the current session.
    local states = require("snacks.picker.resume").state
    local items = {}
    local width = 0
    for name, state in pairs(states) do
        -- vim.ui.select callbacks are single-use.
        if name ~= history_source and name ~= "select" then
            width = math.max(width, vim.api.nvim_strwidth(name))
            local filter = state.filter
            local query = vim.trim(filter.search .. " " .. filter.pattern)
            items[#items + 1] = { text = name .. " " .. query, source = name, query = query }
        end
    end
    if #items == 0 then
        vim.notify("No picker history yet", vim.log.levels.INFO)
        return
    end
    table.sort(items, function(a, b)
        return states[a.source].added > states[b.source].added
    end)

    Snacks.picker.pick({
        source = history_source,
        title = "Picker History",
        items = items,
        layout = { preset = "select" },
        format = function(item)
            return { { Snacks.picker.util.align(item.source, width + 2), "SnacksPickerLabel" }, { item.query } }
        end,
        on_close = function()
            -- Snacks saves the picker after on_close, even when cancelled.
            vim.schedule(function()
                states[history_source] = nil
            end)
        end,
        confirm = function(picker, item)
            picker:close()
            if item then
                vim.schedule(function()
                    Snacks.picker.resume(item.source)
                end)
            end
        end,
    })
end

return M
