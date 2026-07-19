" Native LSP keybindings — overrides via LspAttach in after/plugin/lsp.lua
" Keep these as vimscript fallback for diagnostics etc.

" GoTo code navigation
nmap <silent><nowait> gd :lua vim.lsp.buf.definition()<CR>
nmap <silent><nowait> gy :lua vim.lsp.buf.type_definition()<CR>
nmap <silent><nowait> gi :lua vim.lsp.buf.implementation()<CR>
nmap <silent><nowait> gr :lua vim.lsp.buf.references()<CR>

" Hover
nnoremap <silent> K :lua vim.lsp.buf.hover()<CR>

" Rename & code actions
nmap <leader>rn :lua vim.lsp.buf.rename()<CR>
xmap <leader>a  :lua vim.lsp.buf.code_action()<CR>
nmap <leader>a  :lua vim.lsp.buf.code_action()<CR>

" Commands
command! -nargs=0 Format :lua vim.lsp.buf.format({ async = true })
