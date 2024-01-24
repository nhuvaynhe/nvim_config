vim.opt.laststatus = 2 -- Or 3 for global statusline
vim.opt.statusline = " %f %m %= %l:%c ♥ "

require('rose-pine').setup({
    disable_background = true,

    styles = {
        bold = true,
        italic = false,
        transparency = false,
    },

    groups = {
        border = "muted",
        link = "iris",
        panel = "surface",

        error = "love",
        hint = "iris",
        info = "foam",
        warn = "gold",

        git_add = "foam",
        git_change = "rose",
        git_delete = "love",
        git_dirty = "rose",
        git_ignore = "muted",
        git_merge = "iris",
        git_rename = "pine",
        git_stage = "iris",
        git_text = "rose",
        git_untracked = "subtle",

        headings = {
            h1 = "iris",
            h2 = "foam",
            h3 = "rose",
            h4 = "gold",
            h5 = "pine",
            h6 = "foam",
        },
        -- Alternatively, set all headings at once.
        -- headings = "subtle",
    },

    highlight_groups = {
        StatusLine = { fg = "love", bg = "iris", blend = 10 },
        StatusLineNC = { fg = "subtle", bg = "surface" },

        Identifier = { fg = "text", italic = false },
        Conditional = { fg = "gold", italic = false },
        Comment = { italic = true },
        VertSplit = { fg = "pine", bg = "pine" },
        Keyword = { fg = "rose", italic = false },
        Function = { fg = "love", italic = false },
        Label = { fg = "gold", italic = false },
    }
})

function ColorMyPencils(color) 
	color = color or "rose-pine-moon"
    vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

end

ColorMyPencils()
