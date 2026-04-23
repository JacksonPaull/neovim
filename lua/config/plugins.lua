-- Setup all packages in the plugins directory

require("lazy").setup("plugins", {
	checker = {enabled = true},
	ui = {
		border = "rounded",
		title = "Plugin Manager",
		title_pos = "center",
	},
	rocks = {
		enabled = false,
		hererocks = false
	}
})


