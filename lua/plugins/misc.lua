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
        config = function()
            vim.notify = require 'notify'

            require('notify').setup {
                timeout = 3000,
                stages = 'fade',
                render = 'compact',
                top_down = true,
            }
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
        version = '^4.0.0', -- Use for stability; omit to use `main` branch for the latest features
        event = 'VeryLazy',
        dependencies =  'nvim-treesitter/nvim-treesitter-textobjects',
        -- Optional: See `:h nvim-surround.configuration` and `:h nvimsurround.setup` for details
        -- config = function()
        --     require("nvim-surround").setup({
        --         -- Put your configuration here
        --     })
        -- end
    },
}
