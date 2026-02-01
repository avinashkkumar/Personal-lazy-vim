return {
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
		opts = function(_, opts)
			local luasnip = require("luasnip")
			require("luasnip.loaders.from_vscode").lazy_load()

			opts.snippet = {
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end,
			}

			opts.sources = opts.sources or {}
			table.insert(opts.sources, { name = "nvim_lsp" })
			table.insert(opts.sources, { name = "luasnip" })
		end,
	},
}
