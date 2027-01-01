function! LspCheckCommand() abort
  return lsp_settings#exec_path('svelteserver')
endfunction
