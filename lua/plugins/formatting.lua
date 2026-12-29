-- Lightweight yet powerful formatter
-- https://github.com/stevearc/conform.nvim

vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })

local conform = require('conform')

conform.setup({
    default_format_opts = { lsp_format = 'fallback' },
    formatters_by_ft = {
        cs = { 'csharpier' },
        go = { 'goimports', 'gofumpt' },
        json = { 'prettierd' },
        lua = { 'stylua' },
        markdown = { 'prettierd' },
        python = { 'ruff_organize_imports', 'ruff_format' },
        rust = { 'rustfmt' },
        sh = { 'shfmt' },
        sql = { 'sqruff' },
        toml = { 'taplo' },
        yaml = { 'yamlfmt' },
        zig = { 'zigfmt' },
    },
    format_on_save = { timeout_ms = 500 },
    formatters = {
        -- Without a project .sqruff, use the layout-only defaults from sqruff.cfg
        sqruff = {
            prepend_args = function(_, ctx)
                if vim.fs.find('.sqruff', { path = ctx.dirname, upward = true })[1] then
                    return {}
                end
                return { '--config', vim.fs.joinpath(vim.fn.stdpath('config'), 'sqruff.cfg') }
            end,
        },
    },
    notify_on_error = false,
})

vim.keymap.set({ 'n', 'v' }, '<leader>cf', function() conform.format({ async = true }) end, { desc = 'Format buffer' })
