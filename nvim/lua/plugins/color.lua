-- color theme
return {
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				transparent = false,
			})
			vim.cmd.colorscheme("kanagawa-dragon")
		end,
	},
}
