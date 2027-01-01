function! s:svelte_command() abort
  let l:wrapper = lsp_settings#exec_path('svelte-language-server')
  return empty(l:wrapper) ? lsp_settings#exec_path('svelteserver') : l:wrapper
endfunction

call lsp_settings#register_server({
    \ 'name': 'svelte-language-server',
    \ 'cmd': {server_info->lsp_settings#get('svelte-language-server', 'cmd', [s:svelte_command()]+lsp_settings#get('svelte-language-server', 'args', ['--stdio']))},
    \ 'root_uri':{server_info->lsp_settings#get('svelte-language-server', 'root_uri', lsp_settings#root_uri('svelte-language-server'))},
    \ 'initialization_options': lsp_settings#get('svelte-language-server', 'initialization_options', {}),
    \ 'allowlist': lsp_settings#get('svelte-language-server', 'allowlist', ['svelte']),
    \ 'blocklist': lsp_settings#get('svelte-language-server', 'blocklist', []),
    \ 'config': lsp_settings#get('svelte-language-server', 'config', lsp_settings#server_config('svelte-language-server')),
    \ 'workspace_config': lsp_settings#get('svelte-language-server', 'workspace_config', {}),
    \ 'semantic_highlight': lsp_settings#get('svelte-language-server', 'semantic_highlight', {}),
    \ })
