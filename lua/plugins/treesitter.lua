local ignored = { "latex" }

vim.api.nvim_create_user_command("TSInstallDefaults", function()
	require("nvim-treesitter").install({
		"angular",
		"c",
		"gitcommit",
		"java",
		"javascript",
		"json",
		"lua",
		"markdown",
		"markdown_inline",
		"odin",
		"query",
		"rust",
		"sql",
		"typescript",
		"vim",
		"vimdoc",
		"xml",
		"yaml",
		"wgsl",
		"zig",
	})
end, { desc = "install default grammars for treesitter" })

return {
	-- { "nvim-treesitter/playground" },
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		opts = {
			highlight = {
				enable = true,
				disable = ignored,
				additional_vim_regex_highlighting = false,
			},
		},
	},
}
