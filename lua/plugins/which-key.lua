-- Show available keybinds
-- https://github.com/folke/which-key.nvim

vim.pack.add({ 'https://github.com/folke/which-key.nvim' })

require('which-key').setup({
    preset = 'modern',
    delay = 0,
    spec = {
        { '[', group = 'Prev' },
        { ']', group = 'Next' },
        { 'g', group = 'Goto' },
        { 'gr', group = 'LSP actions', mode = { 'n' } },
        { '<leader>b', group = 'Debug' },
        { '<leader>c', group = 'Code' },
        { '<leader>d', group = 'Diagnostics' },
        { '<leader>f', group = 'Find', mode = { 'n', 'v' } },
        { '<leader>g', group = 'Git hunk', mode = { 'n', 'v' } },
        { '<leader>t', group = 'Toggle features' },
    },
})
