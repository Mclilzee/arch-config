if expand('%:p:h') =~# '/custom-dir\(/\|$\)'
    setlocal makeprg=../../../gradlew\ --configure-on-demand
    setlocal errorformat=%t:\ file://%f:%l:%c\ %m,%t:\ file://%f:%l:%c\ %m,%-G%.%#
    nnoremap <leader>c <cmd>make compileKotlin<CR>
    nnoremap <leader>r <cmd>make boottestrun -x test<CR>
elseif findfile('build.gradle.kts', expand('%:p:h') . ';') !=# ''
    setlocal makeprg=./gradlew
    setlocal errorformat=%t:\ file://%f:%l:%c\ %m,%t:\ file://%f:%l:%c\ %m,%-G%.%#
    nnoremap <leader>c <cmd>make check<CR>
    nnoremap <leader>r <cmd>make run<CR>
endif

