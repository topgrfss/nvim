vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.cursorline = false

vim.opt.tabstop = 8       -- Ширина табуляции (визуально)
vim.opt.softtabstop = 8   -- Сколько пробелов вставлять при нажатии Tab
vim.opt.expandtab = true  -- Превращать Tab в пробелы (рекомендуется для C++)

vim.opt.clipboard = "unnamedplus"

vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#000000" })

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99 -- Чтобы при открытии файла всё не было сразу свернуто
vim.opt.foldcolumn = "0" -- Добавит небольшую полоску слева, показывающую уровни вложенности

vim.api.nvim_set_hl(0, "Folded", { bg = "#000000", fg = "#eb6f92", italic = true })
vim.opt.fillchars = { fold = " ", foldopen = "", foldsep = " ", foldclose = "" }

require'colorizer'.setup()

vim.opt.conceallevel = 2 -- Скрывать разметку, заменяя её на красоту
vim.g.have_nerd_font = true

-- 1. Устанавливаем тему
local ok, _ = pcall(vim.cmd, "colorscheme rose-pine")

-- 2e Если тема загрузилась, перекрашиваем её в "Хакерский Бордовый"
if ok then
    -- Делаем фон абсолютно черным (#000000)
    local highlights = {
        Normal = { bg = "#000000", fg = "#e0def4" },
        NormalFloat = { bg = "#000000" },
        ColorColumn = { bg = "#1a1010" }, -- Едва заметная бордовая полоса
        
        -- Бордовые акценты для кода
        Comment = { fg = "#eb6f92", italic = true },   -- Темно-бордовые комментарии
        Function = { fg = "#eb6f92", bold = true },    -- Розово-бордовые функции
        Keyword = { fg = "#952d2d" },                  -- Чисто бордовые ключевые слова
        Statement = { fg = "#952d2d" },
        
        -- Treesitter акценты
        ["@operator"] = { fg = "#eb6f92" },
        ["@variable"] = { fg = "#e0def4" },
    }

    for group, settings in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, settings)
    end
end
 
function _G.status_line()
    local stats = vim.diagnostic.count(0)
    local errors = stats[vim.diagnostic.severity.ERROR] or 0
    local warnings = stats[vim.diagnostic.severity.WARN] or 0
    
    local ft = vim.bo.filetype
    if ft == "" then ft = "none" end

    local diag = ""
    if errors > 0 then
        diag = diag .. " 󰅚 " .. errors
    end
    if warnings > 0 then
        diag = diag .. " 󰀪 " .. warnings
    end
    
    if diag ~= "" then diag = " |" .. diag .. " | " end

    return string.format(" %%f %%m %%= %s %s %%l:%%c ", ft, diag)
end
function _G.custom_fold_text()
  local line = vim.fn.getline(vim.v.foldstart)
  local line_count = vim.v.foldend - vim.v.foldstart + 1
  return "  " .. line .. "    " .. line_count .. " lines "
end

vim.opt.foldtext = "v:lua.custom_fold_text()"
vim.opt.statusline = "%!v:lua.status_line()"
