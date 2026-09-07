" .vimrc
"

set t_Co=256
colorscheme zenburn

filetype indent plugin on
syntax on

set ignorecase
set smartcase

set ls=2
set number
set ruler
set smarttab
set nowrap

set backspace=indent,eol,start
set ts=4 sw=4
set listchars=tab:.\ ,eol:!

:nnoremap <silent> <leader>s :let _s=@/<Bar>:%s/\s\+$//e<Bar>:let @/=_s<Bar>:nohl<CR>

highlight RedundantWhitespace ctermbg=blue guibg=blue
match RedundantWhitespace /[\t]\+[ ]\+[\t]\+\|[ ]\+[\t]\+[ ]\+\|[\t]\+[ ]\+\|[ ]\+[\t]\+\|^[ ]\+\|[\t ]\+$/

set nocursorcolumn
set nocursorline
syntax sync minlines=256

" override colorscheme
highlight Search ctermfg=0 ctermbg=220

" set Search highlighting on
set hlsearch

" typescript
autocmd BufNewFile,BufRead *.ts setlocal filetype=typescript
