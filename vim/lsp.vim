lua << EOF
-- Diagnostic config
vim.diagnostic.config{
  virtual_text = true,
  float = {
    border = 'rounded',
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '✘',
      [vim.diagnostic.severity.WARN]  = '▲',
      [vim.diagnostic.severity.INFO]  = '●',
      [vim.diagnostic.severity.HINT]  = '⚑',
    },
  },
  update_in_insert = false,
  severity_sort = true,
}

-- Diagnostic navigation
vim.keymap.set('n', '[g', vim.diagnostic.goto_prev, { silent = true })
vim.keymap.set('n', ']g', vim.diagnostic.goto_next, { silent = true })
vim.keymap.set('n', '<c-p>', vim.diagnostic.goto_prev, { silent = true })
vim.keymap.set('n', '<c-n>', vim.diagnostic.goto_next, { silent = true })
EOF

hi DiagnosticVirtualTextError guibg=none
hi DiagnosticFloatingError guibg=none
hi DiagnosticError guibg=none
hi link DiagnosticVirtualTextWarn DiagnosticVirtualTextError
hi link DiagnosticVirtualTextInfo DiagnosticVirtualTextError
hi link DiagnosticVirtualTextHint DiagnosticVirtualTextError
