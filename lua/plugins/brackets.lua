return {
    {
        'nvim-mini/mini.pairs',
        event = 'VeryLazy',
        opts = {},
    },

    -- Add, change, and delete surrounding pairs
    {
        'nvim-mini/mini.surround',
        event = 'VeryLazy',
        opts = function() return { mappings = require('config.keymaps').surround } end,
    },
}
