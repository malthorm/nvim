-- Enable spell checking
vim.cmd('setlocal spell spelllang=en_us,de_de')
vim.cmd('setlocal wrap')

-- Treesitter-based folding (works well for Typst headings)
vim.cmd('setlocal foldmethod=expr foldexpr=v:lua.vim.treesitter.foldexpr()')

-- Visual line motions for prose-heavy parts
vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { buffer = 0, expr = true })
vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { buffer = 0, expr = true })

-- Disable built-in `gO` in favor of mini.basics
pcall(vim.keymap.del, 'n', 'gO', { buffer = 0 })

-- mini.surround: $...$ for inline math, *...* for bold
vim.b.minisurround_config = {
  custom_surroundings = {
    -- Inline math: saiwm wraps word in $ $
    m = {
      input = { '%$().-()%$' },
      output = { left = '$', right = '$' },
    },
    -- Display math: saipM wraps paragraph in $ ... $ on own lines
    M = {
      input = { '%$ ().-() %$' },
      output = { left = '$ ', right = ' $' },
    },
  },
}

-- 4-space indent reads better for Typst code blocks
vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
