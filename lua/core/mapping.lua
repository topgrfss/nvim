-- Лидер-клавиша (пробел обычно удобнее всего)
vim.g.mapleader = " "

-- Пример общих биндов
vim.keymap.set('n', '<leader>e', ':Ex<CR>')
vim.keymap.set('n', '<leader>w', ':w<CR>')
vim.keymap.set('n', '<leader>q', ':wq<CR>')

vim.keymap.set('n', '<leader>cf', vim.lsp.buf.format, {})
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)

vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv")

-- Эти бинды будут работать везде, где включен LSP
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(e)
    local opts = { buffer = e.buf }
    
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>cf', vim.lsp.buf.format, opts)
  end
})

-- Telescope (Поиск файлов и текста)
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Поиск файлов' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Поиск текста во всех файлах' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Список открытых буферов' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Поиск по справке (help)' })

-- Git бинды
vim.keymap.set('n', '<leader>gs', vim.cmd.Git, { desc = 'Git статус' })
vim.keymap.set('n', '<leader>ga', ':Git add .<CR>', { desc = 'Git add all' })
vim.keymap.set('n', '<leader>gc', ':Git commit<CR>', { desc = 'Git commit' })
vim.keymap.set('n', '<leader>gp', ':Git push<CR>', { desc = 'Git push' })

local flash = require("flash")

-- 1. Основной прыжок (нажимаешь s, затем 2 буквы цели)
vim.keymap.set({ "n", "x", "o" }, "s", function() flash.jump() end, { desc = "Flash Jump" })

-- 2. Выбор дерева (нажимаешь S, чтобы выделить весь блок кода/функцию)
vim.keymap.set({ "n", "x", "o" }, "S", function() flash.treesitter() end, { desc = "Flash Treesitter" })

-- 3. Прыжок на удаленное слово (копировать/удалить слово в другом месте)
vim.keymap.set("o", "r", function() flash.remote() end, { desc = "Remote Flash" })

-- Перемещение строк вверх и вниз (Alt+j/k)
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Запоминание позиции курсора при выходе из файла
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
