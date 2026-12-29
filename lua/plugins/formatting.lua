-- Lightweight yet powerful formatter
-- https://github.com/stevearc/conform.nvim

vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })

local conform = require('conform')

local csharpier_cache = nil
local function csharpier_config()
    if csharpier_cache then
        return csharpier_cache
    end

    local command = vim.fn.executable('csharpier') == 1 and 'csharpier' or 'dotnet csharpier'
    local version_out = vim.fn.system(command .. ' --version')
    local is_new = (tonumber((version_out or ''):match('^(%d+)')) or 0) >= 1

    csharpier_cache = {
        command = command,
        args = is_new and { 'format', '$FILENAME' } or { '--write-stdout' },
        stdin = not is_new,
        require_cwd = false,
    }
    return csharpier_cache
end

-- gopls formats with gofumpt (see lsp/gopls.lua) but leaves imports alone, so run its
-- organize-imports action first: adds missing imports and drops unused ones, like goimports.
local function organize_go_imports(bufnr)
    if vim.bo[bufnr].filetype ~= 'go' then
        return
    end
    local client = vim.lsp.get_clients({ bufnr = bufnr, name = 'gopls' })[1]
    if not client then
        return
    end

    local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
    params.context = { only = { 'source.organizeImports' }, diagnostics = {} }
    local response = client:request_sync('textDocument/codeAction', params, 1000, bufnr)
    for _, action in ipairs(response and response.result or {}) do
        if not action.edit and client:supports_method('codeAction/resolve') then
            local resolved = client:request_sync('codeAction/resolve', action, 1000, bufnr)
            action = resolved and resolved.result or action
        end
        if action.edit then
            vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        end
    end
end

conform.setup({
    default_format_opts = { lsp_format = 'fallback' },
    formatters_by_ft = {
        cs = { 'csharpier' },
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
    -- Go has no formatter here: it falls back to gopls after imports are organized
    format_on_save = function(bufnr)
        organize_go_imports(bufnr)
        return { async = false, timeout_ms = 500 }
    end,
    formatters = {
        csharpier = function() return csharpier_config() end,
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

vim.keymap.set({ 'n', 'v' }, '<leader>cf', function()
    organize_go_imports(0)
    conform.format({ lsp_format = 'fallback', async = true })
end, { desc = 'Format buffer' })
