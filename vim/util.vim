function! util#source(path)
	let full_path = $HOME . '/.config/nvim/vim/' . a:path
	exec 'source ' . full_path
endfunction

function! util#LoadVimScript()
  " Description: Executes .auto.vim script located in the working directory
  " where vim is executed but securelly checking if it has defined the correct
  " password comparing it with hashed result that g:auto_hashkey contains.
  " Define g:auto_hashkey with your hashed password.
  "
  " Run in vimscript `echom sha256("<your password here>") and copy the output
  " in g:auto_hashkey.
  "
  " If you want to allow automatic script in your working directory, create a
  " file called .auto.vim and write there your commands but first define a
  " variable called g:auto_password="<your password>". Remember discard this
  " file from your repositories including the file in .gitignore when using
  " git or whatever is the mechanism your favourite control version software
  " uses.
  let auto = v:false 

  for d in readdir('.')
    if d == '.auto.vim'
      let auto = v:true
    endif
  endfor
  
  if auto
    for l in readfile('.auto.vim')
      if (l =~ "^ *let *\\(g:\\)\\?auto_password *= *\\(['\"]\\).\\+\\2 *$") > 0
        let password = substitute(l,
              \ "^ *let *\\(g:\\)\\?auto_password *= *\\(['\"]\\)\\(.\\+\\)\\2 *$", "\\3", "")
        if sha256(password) == g:auto_hashkey
          source .auto.vim
        endif
      endif
    endfor
  endif
endfunction

augroup AutoFile
  au!
  autocmd VimEnter * call util#LoadVimScript()
augroup END

" My password sha-256 hashed
let g:auto_hashkey = "a2897883555df9cfeacada1cce1515ead41209634ec47a525d581e27952b0632"

