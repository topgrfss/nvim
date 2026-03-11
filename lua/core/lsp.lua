local servers = { 'clangd', 'pyright', 'bashls', 'lua_ls' }
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Настройка отображения ошибок (чтобы они были видны в коде)
vim.diagnostic.config({
    virtual_text = true, -- Текст ошибки прямо в строке
    signs = true,        -- Иконки слева
    underline = true,    -- Подчеркивание
})

for _, server in ipairs(servers) do
    -- Проверка на исполняемый файл
    if vim.fn.executable(server) == 1 or (server == 'pyright' and vim.fn.executable('pyright-langserver') == 1) then
        vim.lsp.config(server, {
            capabilities = capabilities,
            on_attach = function(_, bufnr)
                local opts = { buffer = bufnr }
                
                -- Твои бинды в твоем стиле
                vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
                vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
                vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
                vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
                vim.keymap.set('n', '<leader>cf', vim.lsp.buf.format, opts)
                
                -- Диагностика (ошибки)
                vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
                vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
            end,
        })
        vim.lsp.enable(server)
    end
end
