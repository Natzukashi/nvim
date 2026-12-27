return {
    -- Auto-close brackets, quotes, and pairs
    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        opts = {
            check_ts = true, -- Use Treesitter to avoid pairing inside strings/comments
        },
    },

    -- Add, change, and delete surrounding pairs (ys, cs, ds)
    {
        'kylechui/nvim-surround',
        version = '*', -- Use stable releases
        event = 'VeryLazy',
        opts = {}, -- Empty table loads default keymaps (ys, cs, ds, S in visual mode)
    },
}
