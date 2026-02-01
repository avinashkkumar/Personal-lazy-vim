return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- Force it to load early
    lazy = false,
    priority = 1000,
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "python",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "markdown",
        "markdown_inline",
      },
      -- sync_install forces Neovim to wait for the ensure_installed parsers
      sync_install = true,
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    },
  },
}
