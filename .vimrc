set nocompatible

call plug#begin()
    Plug 'vim-airline/vim-airline'
    Plug 'tpope/vim-fugitive'
call plug#end()

filetype plugin on
syntax on
set ruler
set encoding=utf-8
set wrap
set smartindent
set cursorcolumn
set tabstop=4 shiftwidth=4 expandtab
set wildmenu
set wildmode=list:longest
set hidden
set ttyfast
set showmode
set showcmd
set laststatus=2
set clipboard=unnamedplus
colorscheme zaibatsu

augroup remember_folds
    autocmd!
    autocmd BufWinLeave ?* mkview | filetype detect
    autocmd BufWinEnter ?* silent loadview | filetype detect
augroup END

set number
          
augroup numbertoggle
  autocmd!
  autocmd BufEnter,FocusGained,InsertLeave,WinEnter * if &nu && mode() != "i" | set rnu   | endif
  autocmd BufLeave,FocusLost,InsertEnter,WinLeave   * if &nu                  | set nornu | endif
augroup END
