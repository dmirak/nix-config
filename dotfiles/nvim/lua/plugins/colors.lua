return {
    {
	"folke/tokyonight.nvim",
	priority = 1000,
	config = function()
	    require('tokyonight').setup({
		transparent = true,
		on_highlights = function(highlights, colors)
			highlights.LineNr = { fg = colors.dark5 }
			highlights.LineNrAbove = { fg = colors.dark5 }
			highlights.LineNrBelow = { fg = colors.dark5 }
			highlights.Comment = { fg = colors.dark5, italic = true }
		end,
	    })
	    vim.cmd.colorscheme('tokyonight')
	end
    },
    {
	"nvim-lualine/lualine.nvim",
	dependencies = {
	    "nvim-tree/nvim-web-devicons",
	},
	opts = {
	    theme = 'tokyonight',
	}
    }
}
