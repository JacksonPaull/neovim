local builtin = require("telescope.builtin")

return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
	opts = {},
	keys = {
		{"<leader>ff", builtin.find_files, desc="Telescope find files"},
		{"<leader>fg", builtin.live_grep, desc="Telescope live grep"},
		{"<leader>fb", builtin.buffers, desc = "Telescope buffers"},
		{"<leader>fh", builtin.help_tags, desc="Telescope help tags"},
	},
}
