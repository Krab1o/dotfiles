-- Парсеры нужны для nvim-treesitter-context и render-markdown.nvim.
-- Для Go подсветка остаётся на regex-syntax и LSP semantic tokens.
--
-- install() компилирует парсер через tree-sitter-cli асинхронно; при отсутствии
-- tree-sitter-cli в PATH ошибка компиляции придёт отдельным vim.notify из job'а,
-- а не синхронным исключением, так что оборачивать вызов в pcall смысла нет.
local parsers = { 'go', 'gomod', 'gosum', 'gowork', 'markdown', 'markdown_inline' }

require('nvim-treesitter').install(parsers)
