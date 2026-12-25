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

    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        config = true,
        opts = {
            fast_wrap = {},
        },
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },

    {
        'rcarriga/nvim-notify',
        opts = {
            render = 'wrapped-compact', -- Options: "default", "minimal", "simple", "compact", "wrapped-compact"
            stages = 'static', -- Options: "fade_in_slide_out", "fade", "slide", "static"
            timeout = 3000, -- Display duration in milliseconds

            -- Prevent giant popups on long stack traces
            max_height = function() return math.floor(vim.o.lines * 0.75) end,
            max_width = function() return math.floor(vim.o.columns * 0.45) end,
            background_colour = '#000000',
        },
        init = function()
            vim.notify = require 'notify'
        end,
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
    {
        'kylechui/nvim-surround',
        version = '^4.0.0',
        lazy = false,
        event = 'VeryLazy',
        opts = {},
    },
}
