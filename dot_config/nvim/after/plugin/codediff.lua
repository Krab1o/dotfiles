require('codediff').setup {
  diff = {
    gutter_signs = {
      insert_text = '＋',
      delete_text = '－',
      highlight_numbers = true,
      changed_priority = 100,
      unchanged_priority = nil,
    },
  },
}

vim.keymap.set('n', '<leader>gc', '<cmd>CodeDiff<CR>', { desc = 'Review Git changes with CodeDiff' })
