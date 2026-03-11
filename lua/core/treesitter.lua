-- Настройка Treesitter
local ok, ts = pcall(require, 'nvim-treesitter.configs')
if ok then
    ts.setup {
        ensure_installed = { "cpp", "python", "bash", "lua" },
	highlight = {
		enable = true, 
		additional_vim_regex_highlighting = false, -- Чтобы не было конфликтов},
    	}}
end

