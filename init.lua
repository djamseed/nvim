-- Improve startup performance
vim.loader.enable()

-- Enable experimental presentation layer for messages and command-line
local ok, ui2 = pcall(require, 'vim._core.ui2')

if ok then
    ui2.enable({
        enable = true,
        msg = {
            targets = 'cmd',
            dialog = { height = 0.5 },
            msg = { height = 0.5 },
            pager = { height = 1 },
        },
    })
    vim.opt.messagesopt:append('timeout:4500')
end

require('core')
require('plugins')
