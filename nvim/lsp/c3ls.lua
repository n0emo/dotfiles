---@type vim.lsp.Config
return {
  cmd = { "c3ls" },
  root_markers = { "project.json5", "project.json", "manifest.json", ".git" },
  filetypes = { "c3", "c3i" },
}
