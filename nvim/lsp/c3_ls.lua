---@type vim.lsp.Config
return {
  cmd = { "c3_ls" },
  root_markers = { "project.json", "manifest.json", ".git" },
  filetypes = { "c3", "c3i" },
}
