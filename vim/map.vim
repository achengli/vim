" control + backspace will remove the word behind the cursor.
imap <C-h> <C-w>
inoremap <C-BS> <C-w>

" hook function which reloads floating diagnostics message 
" when the cursor moves around diferent lines.
function! FloatingDiagnosticsHook()
  if mode() == 'n'
    if exists('b:last_buffer_line') && b:last_buffer_line != line('.')
      lua vim.diagnostic.open_float()
    endif
    let b:last_buffer_line = line('.')
  endif
endfunction

" auto-command calls FloatingDiagnosticsHook when cursor moves
augroup DiagnosticFloat
  autocmd CursorMoved * silent! call FloatingDiagnosticsHook()
augroup END

vnoremap f y/<c-r>+<CR>
nnoremap <silent> ! :nohl<CR>

" Easy window switch
nnoremap <C-l> <C-w>l
nnoremap <C-h> <C-w>h
nnoremap <C-k> <C-w>k
nnoremap <C-j> <C-w>j

function! Resize(amount)
  let camount = (winnr('l') == winnr() ? (-1) * a:amount : a:amount)
  execute 'vertical resize ' . (camount > 0 ? '+' : '') . camount
endfunction

function! VResize(amount)
  let camount = (winnr('j') == winnr() ? (-1) * a:amount : a:amount)
  execute 'resize ' . (camount > 0 ? '+' : '') . camount
endfunction

nnoremap <silent> <C-A-l> :call Resize(+5)<CR>
nnoremap <silent> <C-A-h> :call Resize(-5)<CR>
nnoremap <silent> <C-A-j> :call VResize(+5)<CR>
nnoremap <silent> <C-A-k> :call VResize(-5)<CR>

nnoremap <silent> [g :lua vim.diagnostic.goto_prev()<CR>
nnoremap <silent> ]g :lua vim.diagnostic.goto_next()<CR>
nnoremap <silent> fg :lua require'telescope'.extensions.live_grep_args.live_grep_args()<CR>
