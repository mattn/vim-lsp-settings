" Members of a workspace must be attached at the workspace root, so look for
" workspace.blood before the nearest package.blood.
function! s:root_uri() abort
  if empty(lsp_settings#get('blood', 'root_uri_patterns', []))
    let l:dir = lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'workspace.blood')
    if !empty(l:dir)
      return lsp#utils#path_to_uri(l:dir)
    endif
  endif
  return lsp_settings#root_uri('blood')
endfunction

call lsp_settings#register_server({
    \ 'name': 'blood',
    \ 'cmd': {server_info->lsp_settings#get('blood', 'cmd', [lsp_settings#exec_path('blood')]+lsp_settings#get('blood', 'args', ['lsp']))},
    \ 'root_uri':{server_info->lsp_settings#get('blood', 'root_uri', s:root_uri())},
    \ 'initialization_options': lsp_settings#get('blood', 'initialization_options', v:null),
    \ 'allowlist': lsp_settings#get('blood', 'allowlist', ['blood']),
    \ 'blocklist': lsp_settings#get('blood', 'blocklist', []),
    \ 'config': lsp_settings#get('blood', 'config', lsp_settings#server_config('blood')),
    \ 'workspace_config': lsp_settings#get('blood', 'workspace_config', {}),
    \ 'semantic_highlight': lsp_settings#get('blood', 'semantic_highlight', {}),
    \ })
