-- Disable built-in runtime plugins
local disabled_builtins = {
    'gzip',
    'matchit',
    'matchparen',
    'netrw',
    'netrwFileHandlers',
    'netrwPlugin',
    'remote_plugins',
    'rplugin',
    'spellfile_plugin',
    'tar',
    'tarPlugin',
    'tohtml',
    'tutor',
    'zip',
    'zipPlugin',
}

for _, plugin in ipairs(disabled_builtins) do
    vim.g['loaded_' .. plugin] = 1
end

vim.g.mapleader = ' '

require('core.options')
require('core.keymaps')
require('core.autocmds')
require('core.lsp')
