return {
    {
        'vague-theme/vague.nvim',
        lazy = false,
        priority = 1000,
        config = function ()
            require("vague").setup({
                transparent = true,
            })
            vim.cmd.colorscheme("vague")
        end
    },
    -- {
    --
    --     'xiyaowong/transparent.nvim',
    --     lazy = false,
    --     config = function()
    --         require('transparent').setup()
    --         require('transparent').clear_prefix 'lualine_c'
    --         require('transparent').clear_prefix 'lualine_x'
    --     end,
    -- },
}
