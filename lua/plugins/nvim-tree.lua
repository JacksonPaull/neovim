return {
	"nvim-tree/nvim-tree.lua",

	lazy=false,
	keys = {
		{"<leader>\\", "<cmd>NvimTreeToggle<cr>", desc = "Toggle filetree"},
	},
	opts = {
		-- config
		sync_root_with_cwd = true,
		respect_buf_cwd = true,
		update_focused_file = {
			enable = true,
			update_root = true,
		}
	},
}
