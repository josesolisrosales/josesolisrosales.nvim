return {
	"loctvl842/monokai-pro.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("monokai-pro").setup({
			filter = "spectrum",
			transparent_background = false,
			terminal_colors = true,
			devicons = true,
		})
		vim.opt.background = "dark"
		vim.cmd.colorscheme("monokai-pro")
	end,
}
