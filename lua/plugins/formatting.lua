return {
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if ft == "python" then
          return false
        end
        return true
      end,
    },
  },
}
