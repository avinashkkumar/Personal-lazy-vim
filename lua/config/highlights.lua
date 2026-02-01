-- Keep unused warnings but stop dimming text
vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {
  fg = nil,
  bg = nil,
  underline = true,
})
