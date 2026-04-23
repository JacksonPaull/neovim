return {
  "luukvbaal/statuscol.nvim",
  lazy = false,

  config = function()
    local builtin = require("statuscol.builtin")
    require("statuscol").setup({
		relculright = true,
		thousands = ',', -- Seperator for line numbers like 1,234,567

		-- ft_ignore = {txt, etc} -- File types which have the status column unset
		clickmod = "c", -- modifier used on click actions. Here its ctrl. e.g. ctrl click closes / opens folds recursively

        segments = {
			-- Absolute line number (right-aligned, muted)
			{
				text = {
					function(args)
						if args.rnu and args.lnum ~= vim.v.lnum then
							return ""
						end
						return string.format("%4d", args.lnum)
					end,
				},
				condition = { true },
				click = "v:lua.ScLa",
				hl = "LineNr",
			},

			-- Separator
			{
				text = { " | " },
				hl = "Comment",
			},

			-- Signs (diagnostics, breakpoints, etc.)
			{
				sign = {
					namespace = { ".*" },
					maxwidth = 1,
					colwidth = 2,
					auto = true,
				},
				click = "v:lua.ScSa",
			},

			-- Fold column
			{
				text = { builtin.foldfunc, " " },
				condition = { builtin.not_empty },
				click = "v:lua.ScFa",
				hl = "FoldColumn",
			},
        },
	})

	-- Highlight for lines close to cursor (within 5)
    vim.api.nvim_set_hl(0, "LineNrNear", {
        fg = vim.api.nvim_get_hl(0, { name = "LineNr" }).fg,
        bold = true,
     })
  end,
}
