vim9script

# Highlight comments in vimscript as errors
# Unused now that this file is vim9script (note that the comment symbol is '#')
# autocmd BufReadPost *.vim,vimrc,.vimrc syn match vimCommentError display "^ *#.*"
# autocmd BufReadPost *.vim,vimrc,.vimrc hi def link vimCommentError Error

# This file was generated from vimconfig.org by using org-babel-tangle.
#
# If you see something you like there might be in-depth explanations to go
# with in vimconfig.org (best viewed with Emacs or vim with the vim-orgmode
# plugin).
#
#     emacs --batch \
#           --eval "(setq org-src-preserve-indentation t)" \
#           vimconfig.org \
#           -f org-babel-tangle
#
# That file is 'tangled' to make this vimrc file which should be pointed to
# by a link '~/.vimrc -> $this_file'

# Re-source on save
augroup AutoReload
  autocmd!
  autocmd BufWritePost $MYVIMRC source $MYVIMRC | popup_notification("Sourced $MYVIMRC", {time: 500, line: 10, col: 20})
augroup END

# Remember position in file (sometimes set in /etc/vim/vimrc)
autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal!  g'\"" | endif

# Always go to line 0 when opening git tmpfiles
autocmd BufReadPost COMMIT_EDITMSG,git-rebase-todo :0

set autoindent

filetype plugin indent on

set tabstop=4       # Display width of \t character
set shiftwidth=4    # Indents will have a width of 4.
set softtabstop=4   # Sets the number of columns for a TAB.
set expandtab       # Expand TABs to spaces.

set listchars=tab:»~,extends:›,precedes:‹,nbsp:·,trail:·
set list

autocmd FileType yaml setlocal tabstop=2 shiftwidth=2 softtabstop=2 expandtab

set textwidth=0

set wrap

set colorcolumn=80

nnoremap j gj
nnoremap k gk
vnoremap j gj
vnoremap k gk

# Keep cursor away from top and bottom of screen
set scrolloff=5

syntax on
set hlsearch       # Highlight search matches
set number         # Show line numbers
set showcmd        # Display incomplete commands at the bottom right
set encoding=utf-8 # Set the default encoding
# Unnecessary: vim default is indent,eol,backspace (in vim9 at least)
set backspace=indent,eol,start # Usual backspace behavior

set shortmess-=S

# Set leader key <Leader>
g:mapleader = ' '

# Complete only common prefix
set wildmode=longest:full

set foldmethod=syntax

# Automatically reload files that changed on disk if they are unmodified in vim
set autoread

# Allow more than the default 10 tabs
set tabpagemax=40

# Always parse whole file when computing syntax highlighting for visible portion
autocmd FileType * syntax sync fromstart

set formatoptions+=l  # Don't break lines longer than textwith if it was already longer
set formatoptions+=j  # Remove comment leader when joining lines
set formatoptions-=o  # Never add comment character when using 'o/O' to create new lines

set t_Co=256 # Apparently this has to be set before setting the color scheme

if $__editor_grayscale == ""
    colorscheme molokai # Requires https://github.com/tomasr/molokai
else
    colorscheme true-monochrome
    highlight ColorColumn ctermbg=236
endif

autocmd FileType markdown setlocal foldexpr=NestedMarkdownFolds()

g:org_todo_keywords = ['TODO', 'GTD-IN', 'GTD-ACTION', 'GTD-PROJECT', 'GTD-NEXT-ACTION', 'GTD-WAITING', 'GTD-SOMEDAY-MAYBE', 'FEEDBACK', 'VERIFY', '|', 'DONE', 'GTD-DONE', 'GTD-REFERENCE', 'GTD-DELEGATED']

g:org_export_emacs = "/usr/bin/emacs"

g:ctrlp_prompt_mappings = {
            \ 'PrtSelectMove("k")': ['<C-p>'],
            \ 'PrtSelectMove("j")': ['<C-n>'],
            \ 'PrtHistory(-1)':     ['<down>'],
            \ 'PrtHistory(1)':      ['<up>'],
            \ 'AcceptSelection("t")': ['<CR>'],
            \ 'AcceptSelection("e")': [''],
            \ }

g:ctrlp_map = '<C-f>'

# For vim-better-whitespace plugin
g:show_spaces_that_precede_tabs = 1

# Always show statusline
set laststatus=2

inoremap jk <ESC>

# Move back one space after leaving insert mode (repeatedly entering
# and leaving insert mode doesn't go backwards).
var CursorColumnI = 0 # the cursor column position in INSERT
autocmd InsertEnter * CursorColumnI = col('.')
autocmd CursorMovedI * CursorColumnI = col('.')
autocmd InsertLeave * if col('.') != CursorColumnI | cursor(0, col('.') + 1) | endif

set timeoutlen=500 ttimeoutlen=50

# Always move forward one char after pasting
nnoremap p pl
nnoremap P Pl

# Cursor stays in the same position in the screen when we scroll mouse wheel
nnoremap <Up> <C-y>k
nnoremap <Down> <C-e>j

# Print quotes from The Shadow (1994) starring Alec Baldwin
nnoremap <Left> <ESC>:echoerr "Your mind is weak."<CR>
nnoremap <Right> <ESC>:echoerr "Your mind is weak."<CR>
inoremap <Up> <C-O>:echoerr "Join me or die"<CR>
inoremap <Down> <C-O>:echoerr "The clouded mind sees nothing"<CR>
inoremap <Left> <C-O>:echoerr "Your mind is weak."<CR>
inoremap <Right> <C-O>:echoerr "The clouded mind sees nothing"<CR>

# Navigate quickfix
nnoremap <leader>cn :cnext<CR>
nnoremap <leader>cp :cprev<CR>

# Emacs bindings to move to start/end of line
inoremap <C-a> <C-o>^
inoremap <C-e> <C-o>$

# Cancel everything with C-g like in Emacs
cnoremap <C-g> <C-c>

# Prevent accidental number increases/decreases
nnoremap <C-a> ^
nnoremap <C-x> <Nop>

# TMUX style split handling
# Create with /,-
nnoremap <C-w>/ :vsplit<CR><C-w>l
nnoremap <C-w>- :split<CR><C-w>j
inoremap <C-w>/ <C-o>:vsplit<CR><C-o><C-w>l
inoremap <C-w>- <C-o>:split<CR><C-o><C-w>j
# Mirror the default keys from normal mode to insert mode
inoremap <C-w>h <C-o><C-w>h
inoremap <C-w>j <C-o><C-w>j
inoremap <C-w>k <C-o><C-w>k
inoremap <C-w>l <C-o><C-w>l
# Resize.  The directions work when in the top-left and may be reversed in other
# situations since they increase/decrease the size of the current pane instead
# of actually moving the divider.
nnoremap <C-w><C-j> 4<C-w>+
nnoremap <C-w><C-k> 4<C-w>-
nnoremap <C-w><C-l> 4<C-w><
nnoremap <C-w><C-h> 4<C-w>>

# Activate search with the same physical key as the English keyboard
nnoremap é /
nnoremap É ?

nnoremap gf <C-w>gf
vnoremap gf <C-w>gf

nnoremap <Leader>sv :source ~/.vim/vimrc<CR>:echoerr "Loaded vimrc"<CR>
nnoremap <Leader>v :tabe ~/.vim/vimrc<CR>

inoremap C-r C-o:r!

# Open and close folds with tab
nnoremap <S-Tab> zA
nnoremap <Tab> za

# Habit breaking
nnoremap <silent> xx :echoerr 'Pressing "x" more than once consecutively is a sign of weakness'<CR>

# Funny thing to show '%' as '.' in Fortran files
# autocmd FileType fortran set conceallevel=2
# autocmd FileType fortran call matchadd('Conceal', '%', 10, -1, {'conceal': '.'})

# Technically version > 8.1.2269 but I only encounter either vim 8.0 or vim 9+
# so this is easier
def g:LoadYcm(unused: number): void
    if v:version >= 900
        # Silent makes it not complain if the package doesn't exits in
        # .vim/pack/*/opt/
        silent! packadd YouCompleteMe
        nnoremap gd :YcmCompleter GoToDefinition<CR>
    endif
enddef
timer_start(500, g:LoadYcm)

# Make sure to always check for a `.ycm_extra_conf.py` in new projects
g:ycm_confirm_extra_conf = 0

runtime macros/justify.vim
# set formatoptions+=t

# Unhighlight search results
nnoremap <leader>c :noh<CR>
nnoremap <ESC><ESC> :noh<CR>
nnoremap <C-l> :noh<CR><C-l>

# Indent with real tabs
def TabMode(nb: number): void
    setlocal listchars=tab:\ \ ,lead:·,trail:·,precedes:←,extends:→
    &tabstop = nb         # Display width of \t character
    &shiftwidth = nb      # Indents will have a width of 4.
    &softtabstop = nb     # Sets the number of columns for a TAB.
    set noexpandtab       # Don't expand tabs to spaces
enddef

# indent with spaces
def SpaceMode(nb: number): void
    setlocal listchars=tab:»~,extends:›,precedes:‹,nbsp:·,trail:·
    &tabstop = nb           # Display width of \t character
    &shiftwidth = nb        # Indents will have a width of 4.
    &softtabstop = nb       # Sets the number of columns for a TAB.
    set expandtab           # Expand TABs to spaces.
enddef

# Command shortcuts
command Tabs :call TabMode(8)
command Spaces :call SpaceMode(4)

# Typing :w[qa]<CR> in insert mode does the command instead
inoremap :w<CR> <ESC>:w<CR>
inoremap :wq<CR> <ESC>:wq<CR>
inoremap :wqa<CR> <ESC>:wqa<CR>

nnoremap <Leader>gf :tabe <cfile><CR>

# Do cursor color stuff (You need let for legacy vimscript: `let &t_SI = ...`)
&t_SI = "\<Esc>]12;green\x7\<Esc>[6 q"
&t_SR = "\<ESC>]12;red\x7"
&t_EI = "\<Esc>]12;yellow\x7\<Esc>[2 q"
autocmd VimLeave * silent !echo -ne "\033]112\007"
if v:version >= 900
    autocmd VimSuspend * silent !echo -ne "\033]112\007"
    autocmd VimResume * silent !echo -ne "\033]12;blue\007"
endif

autocmd VimEnter * silent !echo -e "\033[2 q\033]12;blue\007"

if ! has('gui_running')

    if has('patch-9.1.1984')
        # Load builtin package to send data to the clipboard using OSC52
        # which works over SSH without requiring X-forwarding.
        packadd osc52                # Load the plugin
        g:osc52_force_avail = true   # Bypass detection because of TMUX
        g:osc52_disable_paste = true # The `:help osc52` says to do this
        set clipmethod=osc52         # Set it as the only clipmethod
        set clipboard=unnamedplus    # Not sure why I need this but I do
    else

        packadd vim-oscyank
        # Function to send yanked text to system clipboard via `printf "\033]52;c;%s\007" "$(echo $text | base64)"`
        # Ask me or checkout c56f3fb for a legacy vimscript version
        def g:MyOSCYankAndNormalYank(type: string, ...rest: list<number>): void
            if len(rest) > 0  # Invoked from Visual mode, use '< and '> marks.
                silent exe "normal! `<" .. type .. "`>y"
            elseif type == 'line'
                silent exe "normal! '[V']y"
            elseif type == 'block'
                silent exe "normal! `[\<C-V>`]y"
            else
                silent exe "normal! `[v`]y"
            endif
            legacy call OSCYank(getreg("0"))
        enddef
        # Map Y key to above function
        nmap <silent> y :set opfunc=g:MyOSCYankAndNormalYank<CR>g@
        nmap <silent> yy y_
        vmap <silent> y :<C-U>call g:MyOSCYankAndNormalYank(visualmode(), 1)<CR>
    endif

endif # has('gui_running')

# Highlight set listchars to almost everything and highlight them bright blue
def g:SuperList(): void
    if !exists("g:super_list_enabled")
        g:super_list_enabled = 0
    endif
    if g:super_list_enabled
        setlocal listchars=tab:»~,extends:›,precedes:‹,nbsp:·,trail:·
        setlocal colorcolumn=80
        colorscheme molokai
        g:super_list_enabled = 0
    else
        colorscheme elflord
        setlocal colorcolumn=0
        setlocal listchars=tab:»~,extends:›,precedes:‹,nbsp:·,trail:·,space:\ ,eol:$
        hi SpecialKey ctermfg=cyan ctermbg=blue
        hi NonText ctermfg=cyan
        g:super_list_enabled = 1
    endif
enddef
command SuperList call g:SuperList()

# Mouse can do everything (a means "all")
set mouse=a

g:filetype_to_extension = {
      \ 'cmake': 'cmake',
      \ 'fortran': 'f90',
      \ 'make': 'mk',
      \ 'markdown': 'md',
      \ 'python': 'py',
      \ 'rust': 'rs',
      \ }

def g:InsertTemplate(): void
    var ext = (&filetype != '') ? get(g:filetype_to_extension, &filetype, &filetype) : &filetype
    var template_file = expand('~/.vim/templates/template.') .. ext
    if !filereadable(template_file)
        echo 'No template file template.' .. ext .. ' in ~/.vim/templates/'
        return
    endif
    execute ':0read ' .. template_file
enddef

nnoremap <Leader>t :call g:InsertTemplate()<CR>

# Insert shebang or super shebang in any file type except those that
# remap this to something else
nnoremap <buffer> <Leader>ssb ggi#!/usr/bin/env -S bash -o errexit -o nounset -o errtrace -o pipefail -O inherit_errexit -O nullglob -O extglob<CR><BS><CR><ESC>
nnoremap <buffer> <Leader>sb ggi#!/usr/bin/env bash<CR><BS><CR><ESC>

# Highlight markdown code ```<lang> code blocks in that language (needs let in legacy)
g:markdown_fenced_languages = ['python', 'bash=sh', 'fortran', 'c', 'lisp', 'go', 'rust', 'vim']

# Activate AnsiEsc for certain files
autocmd BufRead *.o,*.out,*.log :AnsiEsc
autocmd BufRead *.o,*.out,*.log setlocal nowrap

def MaestroListing(): void
    if has('gui_running')
        set guifont=Monospace\ 12
        set lines=70 columns=120
        highlight Cursor guibg=red
        call timer_start(500, (_: any) => execute('highlight Cursor guibg=red'))
    endif
    :$
    :AnsiEsc
    call timer_start(500, (_: any) => execute("normal 3\<C-e>"))
    popup_notification(
        [
            "Maestro listing",
            "- Moving to end",
            "- Activating AnsiEsc"
        ]
        , {time: 1500, line: 10, col: 20}
    )
enddef
autocmd BufReadPost */maestro_tid* call MaestroListing()
