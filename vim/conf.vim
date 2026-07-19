autocmd BufNewFile,BufRead *.mac,*.max,*.mx,*.maxima silent! set filetype=maxima
autocmd BufNewFile,BufRead *.lisp,*.lsp silent! set filetype=commonlisp
autocmd BufNewFile,BufRead *.m silent! set filetype=octave

hi Comment cterm=italic gui=italic
