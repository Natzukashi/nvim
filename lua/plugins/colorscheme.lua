return {
    {
        'folke/tokyonight.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                transparent = true,
                styles = {
                    floats = "transparent",
                    sidebars = "transparent",
                },
            })
            vim.cmd.colorscheme("tokyonight")
        end
    },
    {
        'xiyaowong/transparent.nvim',
        lazy = false,
        config = function()
            require('transparent').setup()
            require('transparent').clear_prefix 'lualine_c'
            require('transparent').clear_prefix 'lualine_x'
        end,
    },
}
