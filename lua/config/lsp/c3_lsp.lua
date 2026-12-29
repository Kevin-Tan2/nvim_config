-- Save this file in ~/.config/nvim/lsp/c3_lsp.lua
vim.lsp.config("c3_lsp", {
  cmd = { "c3lsp" },
  filetypes = { "c3", "c3i" },
  root_markers = { "project.json", "manifest.json", ".git" },
})
