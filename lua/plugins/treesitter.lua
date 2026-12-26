return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		local ok, ts = pcall(require, "nvim-treesitter.configs")
		if not ok then
			return
		end

		ts.setup({
			highlight = { enable = true },
			indent = { enable = true },
			ensure_installed = {
				"typescript",
				"javascript",
				"tsx",
				"html",
				"css",
				"json",
				"lua",
				"dockerfile",
			},
			auto_install = true,
		})
	end,
}
