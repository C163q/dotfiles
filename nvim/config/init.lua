-- stylua: ignore start
require('core.preload')
-- Set both leaders before lazy.nvim registers plugin mappings.
require('core.keymap')
require('config.lazy')
require('core.basic')
require('config.lsp').setup()
require('core.command')
require('core.highlight')
-- stylua: ignore end
