-- Improve startup performance
vim.loader.enable()

-- Enable experimental presentation layer for messages and command-line
local ok, ui2 = pcall(require, 'vim._core.ui2')

if ok then
    ui2.enable({ enable = true, })
end

require('core')
require('plugins')
