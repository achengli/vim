source $HOME/.config/nvim/vim/util.vim

" Load configuration
for file in ['opt.vim', 'plug/init.vim', 'map.vim', 'lsp.vim', 'conf.vim']
    call util#source(file)
endfor

function! TransparentBg()
    hi Normal guibg=NONE ctermbg=NONE
    hi! link NormalFloat Normal
    hi! link NormalNC Normal
    hi! link SignColumn Normal
    hi NonText guibg=NONE
    hi LineNr ctermbg=NONE guibg=NONE
    hi LineNrBelow guibg=NONE
    hi LineNrAbove guibg=NONE
    hi StatusLine guibg=NONE guifg=NONE
    hi FloatBorder guibg=NONE
    hi EndOfBuffer guibg=none
    hi Comment gui=italic
    hi StatusLine guibg=NONE ctermbg=NONE

    hi TelescopeNormal guibg=none
    hi TelescopePrompt guibg=none
    hi TelescopeBorder guibg=none
    hi TelescopePromptBorder guibg=none
    hi TelescopeResultsBorder guibg=none
    hi TelescopePromptTitle guibg=none
    hi TelescopeTitle guibg=none
    hi TelescopePreviewBorder guibg=none
    hi TelescopeResultsBorder guibg=none

    hi StatusLine gui=none cterm=none
    hi StatusLineNC gui=none cterm=none

    hi StatusLineTerm gui=none cterm=none
    hi StatusLineTermNC gui=none cterm=none
endfunc

augroup BGTRansp
    autocmd! ColorScheme * call TransparentBg()
augroup END

" color vesper
color tempus_classic
