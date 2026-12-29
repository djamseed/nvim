-- Package manager for LSP servers, DAP servers, linters and formatters
-- https://github.com/mason-org/mason.nvim

vim.pack.add({
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
})

require('mason').setup({
    registries = {
        'github:mason-org/mason-registry',
        'github:Crashdummyy/mason-registry',
    },
})

require('mason-tool-installer').setup({
    ensure_installed = {
        -- LSP servers
        'bash-language-server',
        'buf',
        'gopls',
        'json-lsp',
        'lua-language-server',
        'roslyn',
        'ruff',
        'rust-analyzer',
        'terraform-ls',
        'yaml-language-server',
        'zls',

        -- Formatters
        'csharpier',
        'gofumpt',
        'goimports',
        'prettierd',
        'shfmt',
        'sqruff',
        'stylua',
        'taplo',
        'yamlfmt',

        -- Debug adapters (registered with nvim-dap in lua/plugins/debug.lua).
        -- netcoredbg comes from mise: mason's package has no working Apple Silicon build.
        'delve',
    },
})
