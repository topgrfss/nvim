-- lua/core/markdown.lua
local ok, md = pcall(require, 'render-markdown')
if ok then
    md.setup({
        -- Включаем по умолчанию
        enabled = true,
        -- Какие файлы обрабатывать
        file_types = { 'markdown' },
        -- Показывать ли красивые иконки (требует Nerd Font)
        render_modes = { 'n', 'c', 'i' }, -- режимы: normal, command, insert
    })
end
