local M = {}

function M.setup()
    local options = require("core.config").basedpyright or {}
    local diagnostics = {}

    if options.disable_annotation_missing_check ~= false then
        diagnostics = {
            reportUnknownParameterType = "none",
            reportUnknownArgumentType = "none",
            reportUnknownLambdaType = "none",
            reportUnknownVariableType = "none",
            reportUnknownMemberType = "none",
            reportMissingParameterType = "none",
            reportMissingTypeArgument = "none",
            reportAny = "none",
            reportUnannotatedClassAttribute = "none",
        }
    end

    if options.unused_warning ~= false then
        diagnostics.reportUnusedImport = "warning"
        diagnostics.reportUnusedVariable = "warning"
        diagnostics.reportUnusedFunction = "warning"
        diagnostics.reportUnusedClass = "warning"
        diagnostics.reportDuplicateImport = "warning"
    end

    if options.deprecated_warning ~= false then
        diagnostics.reportDeprecated = "warning"
    end

    if options.allow_unused_return ~= false then
        diagnostics.reportUnusedCallResult = "none"
    end

    vim.lsp.config("basedpyright", {
        settings = {
            basedpyright = {
                analysis = { diagnosticSeverityOverrides = diagnostics },
            },
        },
    })
end

return M
