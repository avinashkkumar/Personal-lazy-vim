return {
  {
    "mason-org/mason.nvim", -- Use the new organization name
    opts = {
      ensure_installed = {
        "pyright",
        "ruff",
        "black",
      },
    },
  },
}
