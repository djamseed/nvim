-- Rust language server
-- https://github.com/rust-lang/rust-analyzer

return {
    cmd = { 'rust-analyzer' },
    filetypes = { 'rust' },
    root_markers = {
        { 'Cargo.lock', 'rust-project.json' },
        'Cargo.toml',
        '.git',
    },
    settings = {
        ['rust-analyzer'] = {
            cargo = { allFeatures = true },
            check = { command = 'clippy' },
            inlayHints = {
                closingBraceHints = { enable = false },
                parameterHints = { enable = true },
                typeHints = { enable = true },
            },
        },
    },
}
