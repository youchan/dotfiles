augroup MyAutoCmd
    autocmd!
augroup END

let $CACHE = empty($XDG_CACHE_HOME) ? expand('$HOME/.cache') : $XDG_CACHE_HOME
let $CONFIG = empty($XDG_CONFIG_HOME) ? expand('$HOME/.config') : $XDG_CONFIG_HOME
let $DATA = empty($XDG_DATA_HOME) ? expand('$HOME/.local/share') : $XDG_DATA_HOME
let PATH = expand('/usr/bin') . ":" . $PATH

set clipboard=unnamedplus
set tabstop=2
set softtabstop=2
set shiftwidth=2
set autoindent
set expandtab
set foldlevel=0
set whichwrap=b,s,<,>,[,]

syntax on
set nobackup
set encoding=utf8
set fileencoding=utf8
set list
set listchars=tab:>.,trail:_,eol:↲,extends:>,precedes:<,nbsp:%
set number
set ruler
set imdisable
set hidden

set matchpairs& matchpairs+=<:>

set statusline=%F%m%r%h%w%=\ [%{(&fenc!=''?&fenc:&enc)}/%{&ff}]\[%Y]\[%l,%v][%p%%]
set laststatus=2

set conceallevel=2

let g:python3_host_prog = '/usr/bin/python3'

set packpath^=~/.config/vim

packadd minpac
call minpac#init()
call minpac#add('k-takata/minpac', {'type': 'opt'})

runtime! init/*.vim

let g:enable_bold_font = 1
let g:enable_italic_font = 1
set background=dark

colorscheme iceberg

let b:match_words = "<if>:<end>,<begin>:<end>,<def>:<end>,<class>:<end>"

"-----------------------------------------
" skk.vim
" http://peryaudo.hatenablog.com/entry/20100505/1273048637
if !has('gui_running')
    let g:eskk#directory = "~/.eskk"
    let g:eskk#dictionary = { 'path': "~/.skk-jisyo", 'sorted': 0, 'encoding': 'utf-8', }
    let g:eskk#large_dictionary = { 'path': "~/.eskk/SKK-JISYO.L.utf8", 'sorted': 1, 'encoding': 'utf-8', }
    let g:eskk#enable_completion = 1
    let skk_use_face = 1
end

"-----------------------------------------
" for vim-auto-save
let g:auto_save = 1
let g:auto_save_in_insert_mode = 0
let g:auto_save_no_updatetime = 1

"-----------------------------------------
" markdown-vim
"
let g:markdown_fenced_languages = ['c', 'cpp', 'ruby', 'json']
let g:gfm_syntax_emoji_conceal = 1

"-----------------------------------------
" table-mode
"
let g:table_mode_corner = '|'

"-----------------------------------------
" ref
let g:ref_refe_cmd = $HOME.'/.rbenv/shims/refe' "refeコマンドのパス

"-----------------------------------------
" for NERD Commenter
let g:NERDSpaceDelims = 1
let g:NERDDefaultAlign = 'left'
let g:NERDCustomDelimiters = { 'vim': { 'left': '"' } }

"-----------------------------------------
" for Yazi
let g:yazi_replace_netrw = 1

function! s:GenerateTree() range
    let l:lines = getline(a:firstline, a:lastline)
    let l:len = len(l:lines)
    let l:output = []
    
    " 各階層(depth)で「次に兄弟がいるか」を保持するフラグ配列
    " 0: 自分がその階層の最後 (空白を入れる)
    " 1: 次に兄弟がいる (│ を入れる)
    let l:has_next_sibling = []

    for i in range(l:len)
        let l:line = l:lines[i]
        let l:indent = len(matchstr(l:line, '^\s*'))
        let l:depth = l:indent / 2
        let l:content = substitute(l:line, '^\s*', '', '')

        if l:depth == 0
            call add(l:output, l:content)
        else
            " --- 1. 現在の階層が「最後」かどうか判定 ---
            let l:is_last = 1
            for j in range(i + 1, l:len - 1)
                let l:next_indent = len(matchstr(l:lines[j], '^\s*'))
                if l:next_indent == l:indent
                    let l:is_last = 0
                    break
                elseif l:next_indent < l:indent
                    break
                endif
            endfor

            " 状態を更新
            if len(l:has_next_sibling) < l:depth
                call add(l:has_next_sibling, !l:is_last)
            else
                let l:has_next_sibling[l:depth - 1] = !l:is_last
            endif

            " --- 2. プレフィックス（縦線）の組み立て ---
            let l:prefix = ""
            for d in range(0, l:depth - 2)
                if get(l:has_next_sibling, d, 0)
                    let l:prefix .= "│   "
                else
                    let l:prefix .= "    "
                endif
            endfor

            " --- 3. 枝の結合 ---
            if l:is_last
                call add(l:output, l:prefix . '└── ' . l:content)
            else
                call add(l:output, l:prefix . '├── ' . l:content)
            endif
        endif
    endfor
    
    " バッファの書き換え
    let l:cur_pos = getpos(".")
    execute a:firstline . "," . a:lastline . "delete"
    call append(a:firstline - 1, l:output)
    call setpos(".", l:cur_pos)
endfunction

vnoremap <Leader>tr :call <SID>GenerateTree()<CR>
