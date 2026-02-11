-- treesitter
return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local tsconfig = require("nvim-treesitter")
			tsconfig.install({
			  "lua", "go", "typescript", "javascript", "markdown", "markdown_inline",
			  "python", "ruby", "rust", "zig", "json"
			})
			vim.api.nvim_create_autocmd("FileType", {
			  pattern = { "<filetype>" },
			  callback = function() vim.treesitter.start() end,
			})
			vim.bo.indentexpr = "v:lua.require'vim-treesitter'.indentexpr()"
		end,
	},
}

