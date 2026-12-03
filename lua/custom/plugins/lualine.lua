-- Lualine statusline
return {
	"nvim-lualine/lualine.nvim",
	opts = {
		options = {
			icons_enabled = vim.g.have_nerd_font,
			theme = "monokai-pro",
			component_separators = "|",
			section_separators = "",
		},
	},
}
