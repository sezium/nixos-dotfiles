set nocompatible
let c_no_bracket_error = 1

syntax on
filetype plugin indent on

set showcmd
set mouse=a
set nowrap

set autoindent
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4

set incsearch
set hlsearch
set ignorecase
set smartcase

set backspace=indent,eol,start

vnoremap > >gv
vnoremap < <gv

set noswapfile
set nobackup

set termguicolors
colorscheme morning

highlight Normal      guifg=#e4e4e4 guibg=#000000
highlight Constant    guibg=NONE
highlight EndOfBuffer guibg=NONE

set laststatus=2

highlight StatusBuffer guifg=#00ff00 guibg=#000000
highlight StatusFormat guifg=#ffffff guibg=#000000
highlight StatusType   guifg=#ff5555 guibg=#000000
highlight StatusPath   guifg=#5555ff guibg=#000000
highlight StatusModify guifg=#ffff00 guibg=#000000

set statusline=
set statusline+=%#StatusBuffer#\ %n\ 
set statusline+=%#StatusFormat#%{&ff}
set statusline+=%#StatusType#%y
set statusline+=%#StatusPath#\ %<%F
set statusline+=%#StatusModify#%m
set statusline+=%=
set statusline+=%#StatusBuffer#%5l
set statusline+=%#StatusFormat#/%L
set statusline+=%#StatusBuffer#\ %4v
set statusline+=%#StatusModify#\ 0x%04B
