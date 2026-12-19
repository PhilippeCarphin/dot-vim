" Vim syntax file
"
" Language:     hcron file
" Maintainer:   John Marshall
"
" Last Change:  2010-12-15
"
" Highlights:
" * generic field settings
" * when_* field settings (separately from generic)
" * include "..." directive
" * special $HCRON_* variable names
" * comment lines
"
" Phil: I stumbled accross this file at
" https://code.google.com/archive/p/hcron/downloads (hcron-vim.tgz)
" (wget https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/hcron/hcron-vim.tgz)
" but I couldn't find a more official or recent source for it.

syn include @sh syntax/sh.vim
let b:current_syntax = "hcron"

syn case match

syn match       hcronGenericField       /^[a-zA-Z_]*/ nextgroup=hcronAssign
syn match       hcronWhenField          /^when_\(year\|month\|day\|hour\|minute\|dow\)/ nextgroup=hcronTimeValue
syn match       hcronDirective          /^include .*$/
syn match       hcronVariable           /\$HCRON_[A-Z_]*/
syn match       hcronComment            /^#.*/
syn match       hcronAssign             /=/     nextgroup=hcronValue
syn match       hcronValue              /.*$/ contained
syn region      hcronTimeValue          matchGroup=hcronAssign start='=' end='$' contains=hcronStar contained
syn match       hcronStar                    /\*/
syn match       hcronValue              /.*$/ contained

syn region      hcronCommand matchgroup=hcronCommandLeft start="^command=" end="$" contains=@sh

hi def link     hcronDirective          Define
hi def link     hcronVariable           Identifier
hi def link     hcronGenericField       Type
hi def link     hcronCommandLeft        Keyword
hi def link     hcronWhenField          Type
hi def link     hcronComment            Comment
hi def link     hcronAssign             Operator
hi def link     hcronValue              String
hi def link     hcronStar               Constant
