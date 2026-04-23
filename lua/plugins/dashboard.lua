local blockfont = require("util.blockfont")
local H = {
	text = {
		-- Options for header text
		"NEOVIM",
		"HELLO"
		-- "VS CODE BUT BETTER",
		-- "SUPERIORITY CODEPLEX",
	},
	font = {
		-- Options for font
		"blockfont",
		"bigmono12",
		"bigascii12",
		-- "emboss",
		-- "emboss2",
		-- "pagga",
	},
}


return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  dependencies = {"nvim-tree/nvim-web-devicons" },
  config = function()
		

		local function create_header()
			math.randomseed(os.time())
			local font = H.font[math.random(#H.font)]
			local text = H.text[math.random(#H.text)]

			if font == "blockfont" then
				return blockfont.render(text)
			end

			-- For other fonts, assume toilet font
			local res = vim.fn.system("toilet -f " .. font .. " '"..text.."'")
			local lines = {""}
			for line in res:gmatch("[^\n]+") do
				table.insert(lines, line)
			end
			table.insert(lines, "[ " .. vim.version().major .. "." .. vim.version().minor .. "." .. vim.version().patch .. " ]")
			table.insert(lines, "")
			return lines
		end

        local function pick_quote()
            local quotes = {
                "  do one thing and do it well.",
                "  it works on my machine.",
                "  the best code is no code at all.",
                "  make it work, make it right, make it fast.",
                "  premature optimization is the root of all evil.",
                "  talk is cheap. show me the code.",
            }
            math.randomseed(os.time())
            return quotes[math.random(#quotes)]
        end

        require("dashboard").setup({
            theme = "doom",
            config = {
                header = create_header(),
                center = {
                    {
                        icon = "\u{ea7f}  ",
                        icon_hl = "DashboardIcon",
                        desc = "New file",
                        desc_hl = "DashboardDesc",
                        key = "n",
                        key_hl = "DashboardKey",
                        action = function()
                            vim.cmd("enew")
                            vim.bo.buftype = ""
                            vim.bo.buflisted = true
                        end,
                    },
                    {
                        icon = "\u{f19ba}  ",
                        icon_hl = "DashboardIcon",
                        desc = "Recent files",
                        desc_hl = "DashboardDesc",
                        key = "r",
                        key_hl = "DashboardKey",
                        action = "Telescope oldfiles",
                    },
                    {
                        icon = "\u{f502}  ",
                        icon_hl = "DashboardIcon",
                        desc = "Recent projects",
                        desc_hl = "DashboardDesc",
                        key = "p",
                        key_hl = "DashboardKey",
                        action = "Telescope projects",   -- requires project.nvim
                    },
                    {
                        icon = "\u{f002}  ",
                        icon_hl = "DashboardIcon",
                        desc = "Find file",
                        desc_hl = "DashboardDesc",
                        key = "f",
                        key_hl = "DashboardKey",
                        action = "Telescope find_files",
                    },
                    {
                        icon = "\u{f09a8}  ",
                        icon_hl = "DashboardIcon",
                        desc = "Search text",
                        desc_hl = "DashboardDesc",
                        key = "g",
                        key_hl = "DashboardKey",
                        action = "Telescope live_grep",
                    },
                    {
                        icon = "\u{eb52}  ",
                        icon_hl = "DashboardIcon",
                        desc = "Config",
                        desc_hl = "DashboardDesc",
                        key = "c",
                        key_hl = "DashboardKey",
                        action = "edit " .. vim.fn.stdpath("config") .. "/lua/plugins/",
                    },
                    {
                        icon = "\u{f0206}  ",
                        icon_hl = "DashboardIconQuit",
                        desc = "Quit",
                        desc_hl = "DashboardDesc",
                        key = "q",
                        key_hl = "DashboardKeyQuit",
                        action = "qa",
                    },
                },
                footer = {
                    "",
                    pick_quote(),
                    "",
                },
            },
        })

        -- Highlights — pulls from your colorscheme so it adapts automatically
        local function setup_hl()
            local normal_fg = vim.api.nvim_get_hl(0, { name = "Normal" }).fg
            local comment_fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg
            local keyword_fg = vim.api.nvim_get_hl(0, { name = "Keyword" }).fg
            local string_fg  = vim.api.nvim_get_hl(0, { name = "String" }).fg
            local diag_err   = vim.api.nvim_get_hl(0, { name = "DiagnosticError" }).fg

            vim.api.nvim_set_hl(0, "DashboardHeader",  { fg = keyword_fg, bold = true })
            vim.api.nvim_set_hl(0, "DashboardIcon",    { fg = string_fg })
            vim.api.nvim_set_hl(0, "DashboardIconQuit",{ fg = diag_err })
            vim.api.nvim_set_hl(0, "DashboardDesc",    { fg = normal_fg })
            vim.api.nvim_set_hl(0, "DashboardKey",     { fg = keyword_fg, bold = true })
            vim.api.nvim_set_hl(0, "DashboardKeyQuit", { fg = diag_err, bold = true })
            vim.api.nvim_set_hl(0, "DashboardFooter",  { fg = comment_fg, italic = true })
        end

        setup_hl()

        -- Re-apply when colorscheme changes
        vim.api.nvim_create_autocmd("ColorScheme", {
            callback = setup_hl,
        })
    end,
}
