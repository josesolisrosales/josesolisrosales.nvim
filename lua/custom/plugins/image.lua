-- Inline image rendering in Neovim buffers (markdown + standalone image files).
-- Requires ImageMagick on PATH: `brew install imagemagick`
-- Uses Ghostty's kitty graphics protocol support via the `kitty` backend.
return {
	"3rd/image.nvim",
	build = false,
	-- Markdown loads on filetype; VeryLazy ensures setup() runs early enough to
	-- register the file-hijack autocmds for standalone image files (which have no ft).
	ft = { "markdown", "vimwiki" },
	event = "VeryLazy",
	keys = {
		{
			"<leader>tI",
			function()
				local image = require("image")
				if image.is_enabled() then
					image.disable()
				else
					image.enable()
				end
			end,
			desc = "[T]oggle inline [I]mages",
		},
	},
	opts = {
		backend = "kitty",
		processor = "magick_cli",
		integrations = {
			markdown = {
				enabled = true,
				clear_in_insert_mode = false,
				download_remote_images = true,
				only_render_image_at_cursor = false,
				filetypes = { "markdown", "vimwiki" },
			},
		},
		max_width = nil,
		max_height = nil,
		max_width_window_percentage = nil,
		max_height_window_percentage = 50,
		-- Hide images when the buffer state would make them look broken.
		window_overlap_clear_enabled = true,
		window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
		editor_only_render_when_focused = false,
		tmux_show_only_in_active_window = false,
		-- Auto-render these image files when opened in a buffer.
		hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
	},
}
