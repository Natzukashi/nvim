return {

    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                theme = 'auto',
                component_separators = '│',
                section_separators = '',
            },
            sections = {
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                -- lualine_x = {
                --     {
                --         require('noice').api.status.mode.get,
                --         cond = require('noice').api.status.mode.has,
                --         color = { fg = '#ff9e64' },
                --     },
                -- },
                lualine_z = {
                    function() return '  ' .. os.date '%H:%M' end,
                },
            },
        },
    },

    -- Discord lmfao
    {
        'vyfor/cord.nvim',
        opts = {
            display = {
                theme = 'minecraft',
                flavor = 'accent',
            },
        },
    },
}
