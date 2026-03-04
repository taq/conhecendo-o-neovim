" utilizando fold method como fold-marker, onde os comentários podem indicar folds
" vim:fdm=marker

" configurações básicas {{{
" não precisamos ser totalmente compatíveis com o Vi!
set nocompatible

" habilita syntax highlight
syntax on
" }}}

" encoding {{{
" encoding utilizado dentro do editor
set encoding=utf-8

" encoding utilizado para os arquivos
set fileencoding=utf-8
" }}}

" filetype {{{
" carrega plugins do filetype
filetype plugin on

" habilita indentação do filetype
filetype indent on
" }}}

" teclado {{{
" habilita a tecla ‘líder’ como uma vírgula (,)
let mapleader=","
" }}}

" tabs default {{{
set tabstop=3 		" número de espaços da tabulação
set softtabstop=3	" número de espaços de tabulação para edição
set shiftwidth=3	" número de espaços para usar com a indentação automática
set expandtab		" fim da guerra: use espaços ao invés de tabulações
" }}}

" visual {{{
" número relativo da linha, salva a pátria!
set number relativenumber

" sem ficar piscando, enche o saco
set novisualbell

" indenta linhas novas
set smartindent

" método de fold (dobras) baseado em indentação
set foldmethod=indent

" ignora maiúsculas e minúsculas
set ignorecase

" destaca os termos de pesquisa que foram encontrados
set hlsearch

" mostra o termo de pesquisa enquanto ele é digitado
set incsearch

" sempre usar linhas de status
set laststatus=2

" comprimento máximo do texto inserido antes de quebrar a linha
set textwidth=80
set colorcolumn=80

" destaca a linha que o cursor está
set cursorline

" mostra os parenteses que 'casam'
set showmatch

" posiciona janelas divididas sempre abaixo da atual
set splitbelow
" }}}

" backup {{{
set nobackup      " não mantém arquivos .swp
set writebackup   " cria um arquivo de backup quando sobrescreve
" }}}

" splits {{{
set splitright
" }}}

" sessões {{{
map ms :mksession! ~/.vim/custom/session.vim<CR> 
map rs :source ~/.vim/custom/session.vim<CR>
" }}}

" correção ortográfica {{{
map spon :set spell spelllang=pt<CR>
map spof :set nospell<CR>
" }}}

" plugins {{{
call plug#begin('~/.vim/plugged')

Plug 'folke/tokyonight.nvim'
Plug 'NStefan002/screenkey.nvim'

" telescope
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'

Plug 'vim-scripts/camelcasemotion'
Plug 'scrooloose/nerdcommenter'
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'majutsushi/tagbar'

" snippets
Plug 'tomtom/tlib_vim'
Plug 'MarcWeber/vim-addon-mw-utils'
Plug 'garbas/vim-snipmate'
Plug 'honza/vim-snippets'

" git {{{
Plug 'tpope/vim-fugitive'
Plug 'easymotion/vim-easymotion'
Plug 'airblade/vim-gitgutter'
" }}}

Plug 'junegunn/vim-easy-align'
Plug 'easymotion/vim-easymotion'
Plug 'kshenoy/vim-signature'
Plug 'ryanoasis/vim-devicons'
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
Plug 'ludovicchabant/vim-gutentags'
Plug 'mg979/vim-visual-multi'
Plug 'catgoose/nvim-colorizer.lua'
Plug 'rhysd/open-pdf.vim'
Plug 'tpope/vim-abolish'
Plug 'dense-analysis/ale'
Plug 'lukas-reineke/indent-blankline.nvim'
Plug 'tpope/vim-dadbod'
Plug 'kristijanhusak/vim-dadbod-ui'
Plug 'CRAG666/code_runner.nvim'
Plug 'tpope/vim-rails'

call plug#end()
" }}}

let g:NERDTreeSyntaxDisableDefaultExtensionsMatching = 1

if has('nvim')
   lua require'colorizer'.setup()

lua << EOF
   local highlight = {
      "RainbowGreen",
      "RainbowBlue",
      "RainbowCyan",
      "RainbowYellow",
      "RainbowOrange",
      "RainbowViolet",
      "RainbowRed"
   }

   local hooks = require "ibl.hooks"
   hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
      vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
      vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
      vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
      vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
      vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
      vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
   end)

   require("ibl").setup { indent = { highlight = highlight } }
EOF
en

" sources {{{
source ~/.vim/custom/gui.vim
" }}}

" screenkey {{{
if has('nvim')
lua << EOF
require("screenkey").setup({
   compress_after = 2, -- Comprimir teclas repetidas mais rápido
   clear_after = 2,    -- Limpar teclas mais rápido (padrão é 3)
})
EOF
   nnoremap <leader>t <cmd>Screenkey toggle<cr>
   set timeoutlen=300
en
" }}}

" snippets {{{
imap <Tab> <Plug>snipMateNextOrTrigger
" }}}

nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap nt :NERDTreeToggle<CR>
nnoremap <leader>pi :w <bar> source % <bar> PlugInstall<CR>
nnoremap tb :TagbarToggle<CR>

xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)

autocmd VimEnter * Screenkey toggle

let g:db_ui_use_nerd_fonts=1
nnoremap <leader>db <cmd>DBUIToggle<CR>

" code runner {{{
if has('nvim')
lua << EOF
vim.keymap.set('n', '<leader>r', ':RunCode<CR>', { noremap = true, silent = false })
require('code_runner').setup({
mode = 'float', -- Usar janela flutuante por padrão
float = {
   close_key = '<ESC>',
   border = "rounded",
   height = 0.7,
   width = 0.8,
   x = 0.5,
   y = 0.5,
   border_hl = "FloatBorder",
   float_hl = "Normal",
   blend = 0,
   },
better_term = {
   number = true,
   relativenumber = false
   },
hot_reload = false
})
EOF
en
" }}}

let g:NERDTreeDirArrowExpandable = ''
let g:NERDTreeDirArrowCollapsible = ''
