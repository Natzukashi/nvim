return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        preset = 'helix',
        specs = {
            {"<leader>f", group = "find"},
            {"<leader>n", group = "notifications"},
        },
    },
}
