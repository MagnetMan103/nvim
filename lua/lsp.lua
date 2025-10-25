-- Lua LSP
vim.lsp.config('lua_ls', {
  cmd = {'lua-language-server'},
  filetypes = {'lua'},
  root_markers = {'.luarc.json', '.luarc.jsonc', '.git'},
})
vim.lsp.enable('lua_ls')

-- Python LSP
vim.lsp.config('pyright', {
  cmd = {'pyright-langserver', '--stdio'},
  filetypes = {'python'},
  root_markers = {'pyproject.toml', 'setup.py', 'requirements.txt', '.git'},
})
vim.lsp.enable('pyright')
