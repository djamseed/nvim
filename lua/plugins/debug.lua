-- Debug Adapter Protocol client implementation for Neovim
-- https://github.com/mfussenegger/nvim-dap
-- https://github.com/igorlfs/nvim-dap-view

-- Installed now but loaded on the first debug keypress
vim.pack.add({
    { src = 'https://github.com/mfussenegger/nvim-dap' },
    { src = 'https://github.com/igorlfs/nvim-dap-view' },
    { src = 'https://github.com/leoluz/nvim-dap-go' },
    { src = 'https://github.com/NicholasMata/nvim-dap-cs' },
}, { load = false })

local configured = false

local function configure()
    if configured then
        return
    end
    configured = true

    for _, plugin in ipairs({ 'nvim-dap', 'nvim-dap-view', 'nvim-dap-go', 'nvim-dap-cs' }) do
        vim.cmd.packadd(plugin)
    end

    -- Opens when a session starts and closes when it ends
    require('dap-view').setup({
        auto_toggle = true,
        virtual_text = { enabled = true },
    })

    vim.fn.sign_define('DapBreakpoint', { text = '🔴', texthl = 'DapBreakpoint', linehl = 'DapBreakpoint', numhl = 'DapBreakpoint' })

    -- Resolve adapters from PATH (mason prepends its bin), falling back to the bare name
    local function exe(name)
        local path = vim.fn.exepath(name)
        return path ~= '' and path or name
    end

    -- .NET debugger setup (using nvim-dap-cs)
    require('dap-cs').setup({
        netcoredbg = {
            path = exe('netcoredbg'),
        },
    })

    -- Go debugger setup
    require('dap-go').setup({
        delve = {
            path = exe('dlv'),
        },
    })
end

-- Keymaps. Each one configures the stack before running, so whichever is pressed first works.
local map = function(keys, action, desc)
    vim.keymap.set('n', keys, function()
        configure()
        action()
    end, { desc = desc, silent = true })
end

map('<F5>', function() vim.cmd.DapContinue() end, 'Debug: Start/Continue')
map('<F7>', function() vim.cmd.DapStepInto() end, 'Debug: Step Into')
map('<F8>', function() vim.cmd.DapStepOver() end, 'Debug: Step Over')
map('<S-F8>', function() vim.cmd.DapStepOut() end, 'Debug: Step Out')
map('<F9>', function() vim.cmd.DapViewToggle() end, 'Debug: See last session result')
map('<leader>bb', function() vim.cmd.DapToggleBreakpoint() end, 'Debug: Toggle Breakpoint')
map('<leader>bc', function() vim.cmd.DapClearBreakpoints() end, 'Debug: Clear all Breakpoints')
map(
    '<leader>B',
    -- There is no `:DapSetBreakpoint` command; the API call is the way to set a conditional one
    function() require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: ')) end,
    'Debug: Set conditional Breakpoint'
)
