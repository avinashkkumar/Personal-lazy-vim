-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- Python host path
vim.g.python3_host_prog = "/home/USER/anaconda3/envs/nova/bin/python"

-- VS Code–style diagnostics: no inline messages
vim.diagnostic.config({
  virtual_text = false,
  underline = true,
})

-- UI & Highlight Overrides
-- Wrapping in an autocommand ensures these settings override any theme defaults
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    -- Ensure variables and parameters use standard text color (no dimming)
    vim.api.nvim_set_hl(0, "@variable", { link = "Normal" })
    vim.api.nvim_set_hl(0, "@variable.parameter", { link = "Normal" })
    vim.api.nvim_set_hl(0, "@variable.member", { link = "Normal" })

    -- Clear the LSP Semantic Token groups that cause dimming
    vim.api.nvim_set_hl(0, "@lsp.mod.unnecessary", {})
    vim.api.nvim_set_hl(0, "@lsp.type.unnecessary", {})

    -- Force the diagnostic highlight to NOT dim the foreground text
    -- We link it to 'Normal' but keep the underline configuration
    vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { link = "Normal", default = false })
    vim.api.nvim_set_hl(0, "DiagnosticUnderlineUnnecessary", { underline = true, sp = "gray" })
  end,
})

-- Disable auto-formatting on save globally
vim.g.autoformat = false
