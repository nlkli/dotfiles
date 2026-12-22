set termguicolors
colorscheme default

set number
set relativenumber
set wrap
set scrolloff=5
set sidescrolloff=5
set showmatch
set matchtime=2
set guicursor=i:block

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set smartindent
set autoindent

set ignorecase
set smartcase
set nohlsearch
set incsearch

set hidden
set backspace=indent,eol,start
set noerrorbells
set belloff=all
set mouse=a
set encoding=UTF-8
set modifiable

set nobackup
set nowritebackup
set noswapfile
set undofile
set undolevels=10000
set undodir=~/.vim/undodir.vim

if !isdirectory($HOME . "/.vim/undodir.vim")
    call mkdir($HOME . "/.vim/undodir.vim", "p")
endif

set updatetime=300
set timeoutlen=500
set ttimeoutlen=0
set autoread
set autowrite
set synmaxcol=300
set redrawtime=10000
set maxmempattern=20000

set foldlevel=99

set formatoptions=jcroqlnt
set grepformat=%f:%l:%c:%m
set wildmenu
set wildmode=longest:full,full
set linebreak

syntax on
filetype plugin indent on

let g:netrw_banner=0
let g:netrw_liststyle=1

set langmap=ёй,цw,уe,кr,еt,нy,гu,шi,щo,зp,х[,ъ],фa,ыs,вd,аf,пg,рh,оj,лk,дl,ж\\;,э',яz,чx,сc,мv,иb,тn,ьm,ё`,ЙQ,ЦW,УE,КR,ЕT,НY,ГU,ШI,ЩO,ЗP,Х{,Ъ},ФA,ЫS,ВD,АF,ПG,РH,ОJ,ЛK,ДL,Ж\\:,Э\",ЯZ,ЧX,СC,МV,ИB,ТN,ЬM,Ё~
set langremap

let mapleader=" "

nnoremap <leader>y "+y
xnoremap <leader>y "+y
nnoremap <leader>p "+p
xnoremap <leader>p "+p
nnoremap <leader>P "+P
xnoremap <leader>P "+P
nnoremap <leader>q :x<CR>
nnoremap <leader>w :update<CR>
nnoremap <leader>e :edit %:h<CR>
nnoremap <leader>E :edit .<CR>
nnoremap <leader>r :edit #<CR>
nnoremap <leader>s :%s/\<<C-r><C-w>\>//g<Left><Left>
xnoremap <leader>s y:%s/<C-r>"//g<Left><Left>
nnoremap <leader>b :bnext<CR>
nnoremap <leader>B :bnext<CR>
" nnoremap <leader>o :copen<CR>
" nnoremap <leader>l :lopen<CR>
nnoremap <leader>n :cnext<CR>
nnoremap <leader>N :cprev<CR>
nnoremap <leader>ln :lnext<CR>
nnoremap <leader>lN :lprev<CR>
" nnoremap <leader>c :cclose \| lclose<CR>
nnoremap <leader>t :tabnew \| edit .<CR>
nnoremap <leader>R :source ~/.vim/.vimrc<CR>

nnoremap <leader>н "+y
xnoremap <leader>н "+y
nnoremap <leader>з "+p
xnoremap <leader>з "+p
nnoremap <leader>З "+P
xnoremap <leader>З "+P
nnoremap <leader>й :x<CR>
nnoremap <leader>ц :update<CR>
nnoremap <leader>у :edit %:h<CR>
nnoremap <leader>У :edit .<CR>
nnoremap <leader>к :edit #<CR>
nnoremap <leader>ы :%s/\<<C-r><C-w>\>//g<Left><Left>
xnoremap <leader>ы y:%s/<C-r>"//g<Left><Left>
nnoremap <leader>и :bnext<CR>
nnoremap <leader>И :bnext<CR>
" nnoremap <leader>щ :copen<CR>
" nnoremap <leader>д :lopen<CR>
nnoremap <leader>т :cnext<CR>
nnoremap <leader>Т :cprev<CR>
nnoremap <leader>дт :lnext<CR>
nnoremap <leader>дТ :lprev<CR>
" nnoremap <leader>с :cclose \| lclose<CR>
nnoremap <leader>е :tabnew \| edit .<CR>
nnoremap <leader>К :source ~/.vim/.vimrc<CR>

function! ToggleQfList()
    if !empty(filter(getwininfo(), 'v:val.quickfix'))
        cclose
    else
        copen
    endif
endfunction

function! ToggleLocList()
    if !empty(filter(getwininfo(), 'v:val.loclist'))
        lclose
    else
        lopen
    endif
endfunction

nnoremap <leader>o :call ToggleQfList()<CR>
nnoremap <leader>l :call ToggleLocList()<CR>
nnoremap <leader>щ :call ToggleQfList()<CR>
nnoremap <leader>д :call ToggleLocList()<CR>

if executable("rg")
    set grepprg=rg\ --vimgrep
    command! -nargs=+ -complete=file Rg silent grep! <args> | copen
    nnoremap <leader>g :Rg 
endif

if executable("fd")
    command! -nargs=+ -complete=file Fd
        \ let $FD_ARGS = <q-args> |
        \ set efm=%f |
        \ lexpr system("fd " . $FD_ARGS) |
        \ lopen
    nnoremap <leader>f :Fd 
endif

" recol:start
if !exists("s:recol_cache")
    let s:recol_cache = {}
endif

function! s:RecolCube(v) abort
    return a:v < 48 ? 0 : (a:v < 115 ? 1 : (a:v - 35) / 40)
endfunction

function! s:RecolCterm(hex) abort
    if a:hex ==# ""
        return "NONE"
    endif
    if has_key(s:recol_cache, a:hex)
        return s:recol_cache[a:hex]
    endif
    let l:r = str2nr(a:hex[1:2], 16)
    let l:g = str2nr(a:hex[3:4], 16)
    let l:b = str2nr(a:hex[5:6], 16)
    let l:lv = [0, 95, 135, 175, 215, 255]
    let l:ir = s:RecolCube(l:r)
    let l:ig = s:RecolCube(l:g)
    let l:ib = s:RecolCube(l:b)
    let l:dr = l:r - l:lv[l:ir]
    let l:dg = l:g - l:lv[l:ig]
    let l:db = l:b - l:lv[l:ib]
    let l:dcube = l:dr * l:dr + l:dg * l:dg + l:db * l:db
    let l:avg = (l:r + l:g + l:b) / 3
    let l:gi = l:avg < 3 ? 0 : (l:avg > 238 ? 23 : (l:avg - 3) / 10)
    let l:gv = 8 + l:gi * 10
    let l:dgray = (l:r - l:gv) * (l:r - l:gv) + (l:g - l:gv) * (l:g - l:gv) + (l:b - l:gv) * (l:b - l:gv)
    let l:idx = l:dgray < l:dcube ? 232 + l:gi : 16 + 36 * l:ir + 6 * l:ig + l:ib
    let s:recol_cache[a:hex] = string(l:idx)
    return s:recol_cache[a:hex]
endfunction

function! s:RecolHi(group, fg, bg, ...) abort
    let l:attr = (a:0 >= 1 && a:1 !=# "") ? a:1 : "NONE"
    let l:sp = a:0 >= 2 ? a:2 : ""
    let l:cattr = substitute(l:attr, "under\(curl\|dotted\|double\|dashed\)", "underline", "g")
    let l:cmd = "highlight " . a:group
    let l:cmd .= " guifg=" . (a:fg ==# "" ? "NONE" : a:fg)
    let l:cmd .= " guibg=" . (a:bg ==# "" ? "NONE" : a:bg)
    let l:cmd .= " ctermfg=" . s:RecolCterm(a:fg)
    let l:cmd .= " ctermbg=" . s:RecolCterm(a:bg)
    let l:cmd .= " gui=" . l:attr . " cterm=" . l:cattr
    if l:sp !=# ""
        let l:cmd .= " guisp=" . l:sp
    endif
    execute l:cmd
endfunction

function! s:RecolApply() abort
    if exists("g:colors_name")
        unlet g:colors_name
    endif
    if &background !=# "dark"
        set background=dark
    endif
    highlight clear
    if exists("syntax_on")
        syntax reset
    endif

    if !has("gui_running") && has("termguicolors")
                \ && ($COLORTERM ==# "truecolor" || $COLORTERM ==# "24bit")
        if empty(&t_8f)
            let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
            let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
        endif
        set termguicolors
    endif

    let P = {}
    let P.black   = ["", "#0a0a0a", "#44403c"]
    let P.red     = ["", "#f47e86", "#ff7b77"]
    let P.green   = ["", "#8fbf7a", "#a6d189"]
    let P.yellow  = ["", "#d4b86a", "#e8d07d"]
    let P.blue    = ["", "#7aa2c8", "#8cb4e2"]
    let P.magenta = ["", "#b4a1d8", "#c7b3ee"]
    let P.cyan    = ["", "#76b7b2", "#8ad4ce"]
    let P.white   = ["", "#dcdcdc", "#dcdad9"]
    let P.orange  = ["", "#e59d79", "#f6a87a"]
    let P.pink    = ["", "#d89597", "#e0948f"]
    let P.bg      = ["", "#000000", "#0a0a0a", "#191919", "#2a2a2a", "#4a4a4a"]
    let P.fg      = ["", "#f6f4f3", "#e7e5e4", "#afadad", "#7e7d7d"]
    let P.sel     = ["", "#2c2c2c", "#2e2e2e"]
    let P.cur     = ["", "#f5f5f5", "#0a0a0a"]
    let P.comment = "#8f8d8d"
    let P.diff = {}
    let P.diff["add"]    = "#4d6542"
    let P.diff["del"]    = "#7f4448"
    let P.diff["change"] = "#425669"
    let P.diff["txt"]    = "#4e465c"

    call s:RecolHi("Normal",       P.fg[2], P.bg[2])
    call s:RecolHi("Terminal",     P.fg[2], P.bg[2])
    call s:RecolHi("Directory",    P.blue[1], "")
    call s:RecolHi("EndOfBuffer",  P.bg[2], "")
    call s:RecolHi("NonText",      P.comment, "")
    call s:RecolHi("Conceal",      P.fg[4], "")

    call s:RecolHi("Cursor",       P.cur[2], P.cur[1])
    call s:RecolHi("lCursor",      P.cur[2], P.cyan[1])
    call s:RecolHi("CursorIM",     P.cur[2], P.magenta[1])
    call s:RecolHi("CursorLine",   "", P.bg[3])
    call s:RecolHi("CursorColumn", "", P.bg[3])
    call s:RecolHi("Visual",       "", P.sel[1])
    call s:RecolHi("VisualNOS",    "", P.sel[2])
    call s:RecolHi("MatchParen",   P.orange[1], P.bg[4], "bold")

    call s:RecolHi("LineNr",         P.fg[4], "")
    highlight! link LineNrAbove LineNr
    highlight! link LineNrBelow LineNr
    call s:RecolHi("CursorLineNr",   P.cur[1], P.bg[3], "bold")
    call s:RecolHi("SignColumn",     P.fg[4], P.bg[2])
    call s:RecolHi("FoldColumn",     P.fg[4], P.bg[2])
    call s:RecolHi("CursorLineSign", "", P.bg[3])
    call s:RecolHi("CursorLineFold", P.fg[3], P.bg[3])

    call s:RecolHi("VertSplit",    P.bg[5], P.bg[2])
    call s:RecolHi("WinBar",       P.fg[2], P.bg[2])
    call s:RecolHi("WinBarNC",     P.fg[4], P.bg[1])
    call s:RecolHi("TabLine",      P.fg[3], P.bg[3])
    call s:RecolHi("TabLineSel",   P.cur[1], P.bg[2], "bold")
    call s:RecolHi("TabLineFill",  "", P.bg[1])

    call s:RecolHi("Search",       P.fg[1], P.diff.txt)
    call s:RecolHi("CurSearch",    P.cur[2], P.yellow[1], "bold")
    call s:RecolHi("IncSearch",    P.cur[2], P.orange[1], "bold")

    call s:RecolHi("Pmenu",         P.fg[2], P.bg[3])
    call s:RecolHi("PmenuSel",      P.fg[1], P.bg[5], "bold")
    call s:RecolHi("PmenuMatch",    P.blue[2], P.bg[3], "bold")
    call s:RecolHi("PmenuMatchSel", P.yellow[2], P.bg[5], "bold")
    call s:RecolHi("PmenuKind",     P.magenta[1], P.bg[3])
    call s:RecolHi("PmenuKindSel",  P.magenta[2], P.bg[5], "bold")
    call s:RecolHi("PmenuExtra",    P.fg[4], P.bg[3])
    call s:RecolHi("PmenuExtraSel", P.fg[3], P.bg[5])
    call s:RecolHi("PmenuSbar",     "", P.bg[4])
    call s:RecolHi("PmenuThumb",    "", P.fg[4])
    call s:RecolHi("ComplMatchIns", P.fg[3], "")
    call s:RecolHi("WildMenu",      P.fg[1], P.bg[5], "bold")

    call s:RecolHi("SpellBad",   "", "", "undercurl", P.red[1])
    call s:RecolHi("SpellCap",   "", "", "undercurl", P.yellow[1])
    call s:RecolHi("SpellLocal", "", "", "undercurl", P.cyan[1])
    call s:RecolHi("SpellRare",  "", "", "undercurl", P.magenta[1])

    call s:RecolHi("Question",   P.blue[1], "", "bold")
    call s:RecolHi("MoreMsg",    P.cyan[1], "", "bold")
    call s:RecolHi("ModeMsg",    P.yellow[1], "", "bold")
    call s:RecolHi("WarningMsg", P.yellow[1], "")
    call s:RecolHi("ErrorMsg",   P.red[1], "", "bold")

    call s:RecolHi("DiffAdd",     "", P.diff.add)
    call s:RecolHi("DiffChange",  "", P.diff.change)
    call s:RecolHi("DiffDelete",  P.diff.del, P.diff.del)
    call s:RecolHi("DiffText",    "", P.diff.txt, "bold")
    call s:RecolHi("DiffTextAdd", "", P.diff.add, "bold")

    call s:RecolHi("Folded",       P.fg[3], P.bg[3], "italic")
    call s:RecolHi("QuickFixLine", P.yellow[2], P.sel[2], "bold")

    call s:RecolHi("StatusLine",       P.fg[2], P.bg[3])
    call s:RecolHi("StatusLineNC",     P.fg[4], P.bg[1])
    call s:RecolHi("StatusLineTerm",   P.green[1], P.bg[3])
    call s:RecolHi("StatusLineTermNC", P.fg[4], P.bg[1])
    call s:RecolHi("Title",            P.blue[1], "", "bold")

    call s:RecolHi("Menu",        P.fg[2], P.bg[3])
    call s:RecolHi("Scrollbar",   P.fg[4], P.bg[3])
    call s:RecolHi("Tooltip",     P.fg[2], P.bg[3])
    call s:RecolHi("ToolbarLine", P.fg[2], P.bg[3])
    call s:RecolHi("ToolbarButton", P.fg[1], P.bg[5], "bold")

    call s:RecolHi("ColorColumn", "", P.bg[3])
    call s:RecolHi("SpecialKey",  P.cyan[1], "")
    call s:RecolHi("Whitespace",  P.bg[5], "")

    call s:RecolHi("Comment",        P.comment, "")
    call s:RecolHi("SpecialComment", P.cyan[2], "")
    call s:RecolHi("Constant",       P.orange[1], "")
    call s:RecolHi("String",         P.green[1], "")
    call s:RecolHi("Character",      P.green[2], "")
    highlight! link Number  Constant
    highlight! link Float   Constant
    highlight! link Boolean Constant
    call s:RecolHi("Identifier",     P.fg[2], "")
    call s:RecolHi("Function",       P.blue[1], "")
    call s:RecolHi("Statement",      P.magenta[1], "")
    call s:RecolHi("Conditional",    P.magenta[1], "")
    call s:RecolHi("Repeat",         P.magenta[1], "")
    call s:RecolHi("Label",          P.magenta[2], "")
    call s:RecolHi("Keyword",        P.magenta[1], "")
    call s:RecolHi("Exception",      P.pink[1], "")
    call s:RecolHi("Operator",       P.fg[3], "")
    call s:RecolHi("PreProc",        P.pink[1], "")
    call s:RecolHi("Include",        P.red[1], "")
    call s:RecolHi("Define",         P.pink[1], "")
    call s:RecolHi("Macro",          P.pink[2], "")
    call s:RecolHi("PreCondit",      P.pink[1], "")
    call s:RecolHi("Type",           P.yellow[1], "")
    call s:RecolHi("StorageClass",   P.magenta[2], "")
    call s:RecolHi("Structure",      P.yellow[1], "")
    call s:RecolHi("Typedef",        P.yellow[1], "")
    call s:RecolHi("Special",        P.cyan[1], "")
    call s:RecolHi("SpecialChar",    P.yellow[2], "", "bold")
    call s:RecolHi("Tag",            P.blue[2], "")
    call s:RecolHi("Delimiter",      P.fg[3], "")
    call s:RecolHi("Debug",          P.orange[1], "")
    call s:RecolHi("Underlined",     P.blue[1], "", "underline")
    call s:RecolHi("Ignore",         P.bg[2], "")
    call s:RecolHi("Error",          P.red[1], "")
    call s:RecolHi("Todo",           P.black[1], P.yellow[1], "bold")
    call s:RecolHi("Added",          P.green[1], "")
    call s:RecolHi("Changed",        P.blue[1], "")
    call s:RecolHi("Removed",        P.red[1], "")

    highlight! link diffAdded   Added
    highlight! link diffRemoved Removed
    highlight! link diffChanged Changed
    highlight! link diffFile    Title
    highlight! link diffNewFile Title
    highlight! link diffOldFile Title
    highlight! link diffLine    Special

    call s:RecolHi("htmlTag",        P.fg[3], "")
    call s:RecolHi("htmlEndTag",     P.fg[3], "")
    call s:RecolHi("htmlTagName",    P.red[1], "")
    call s:RecolHi("htmlSpecialTagName", P.red[1], "")
    call s:RecolHi("htmlArg",        P.orange[2], "")
    call s:RecolHi("xmlTag",         P.fg[3], "")
    call s:RecolHi("xmlEndTag",      P.fg[3], "")
    call s:RecolHi("xmlTagName",     P.red[1], "")
    call s:RecolHi("xmlAttrib",      P.orange[2], "")

    for l:n in range(1, 6)
        call s:RecolHi("markdownH" . l:n, P.blue[1], "", "bold")
    endfor
    call s:RecolHi("markdownHeadingDelimiter", P.blue[1], "", "bold")
    call s:RecolHi("markdownBold",        P.red[1], "", "bold")
    call s:RecolHi("markdownItalic",      "", "", "italic")
    call s:RecolHi("markdownBoldItalic",  P.red[1], "", "bold,italic")
    call s:RecolHi("markdownCode",        P.green[2], P.bg[3])
    call s:RecolHi("markdownCodeBlock",   P.fg[2], "")
    call s:RecolHi("markdownCodeDelimiter", P.green[2], "")
    call s:RecolHi("markdownLinkText",    P.magenta[1], "")
    call s:RecolHi("markdownUrl",         P.magenta[2], "", "underline")
    call s:RecolHi("markdownLinkDelimiter",     P.fg[3], "")
    call s:RecolHi("markdownLinkTextDelimiter", P.fg[3], "")
    call s:RecolHi("markdownListMarker",  P.cyan[2], "")
    call s:RecolHi("markdownBlockquote",  P.fg[3], "")
    call s:RecolHi("markdownIdDeclaration", P.blue[2], "")

    call s:RecolHi("jsonKeyword",          P.blue[2], "")
    call s:RecolHi("yamlBlockMappingKey",  P.blue[2], "")
    call s:RecolHi("yamlFlowMappingKey",   P.blue[2], "")
    call s:RecolHi("tomlKey",              P.blue[2], "")
    call s:RecolHi("tomlTable",            P.blue[2], "")

    call s:RecolHi("DiagnosticError", P.red[1], "")
    call s:RecolHi("DiagnosticWarn",  P.yellow[1], "")
    call s:RecolHi("DiagnosticInfo",  P.blue[1], "")
    call s:RecolHi("DiagnosticHint",  P.cyan[1], "")
    call s:RecolHi("DiagnosticOk",    P.green[1], "")
    call s:RecolHi("DiagnosticUnderlineError", "", "", "undercurl", P.red[1])
    call s:RecolHi("DiagnosticUnderlineWarn",  "", "", "undercurl", P.yellow[1])
    call s:RecolHi("DiagnosticUnderlineInfo",  "", "", "undercurl", P.blue[1])
    call s:RecolHi("DiagnosticUnderlineHint",  "", "", "undercurl", P.cyan[1])

    highlight! link ALEError                 DiagnosticUnderlineError
    highlight! link ALEWarning               DiagnosticUnderlineWarn
    highlight! link ALEInfo                  DiagnosticUnderlineInfo
    highlight! link ALEErrorSign             DiagnosticError
    highlight! link ALEWarningSign           DiagnosticWarn
    highlight! link ALEInfoSign              DiagnosticInfo
    highlight! link ALEVirtualTextError      DiagnosticError
    highlight! link ALEVirtualTextWarning    DiagnosticWarn
    highlight! link ALEVirtualTextInfo       DiagnosticInfo
    highlight! link LspErrorHighlight        DiagnosticUnderlineError
    highlight! link LspWarningHighlight      DiagnosticUnderlineWarn
    highlight! link LspInformationHighlight  DiagnosticUnderlineInfo
    highlight! link LspHintHighlight         DiagnosticUnderlineHint
    highlight! link LspErrorText             DiagnosticError
    highlight! link LspWarningText           DiagnosticWarn
    highlight! link LspInformationText       DiagnosticInfo
    highlight! link LspHintText              DiagnosticHint

    let g:colors_name = "Karasu Night"
endfunction
call s:RecolApply()
" recol:end
