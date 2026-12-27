return {
    "folke/snacks.nvim",
    opts = {
        notifier = { enabled = true },
        explorer = {
            enabled = true,
            replace_netrw = true,
            trash = true,
        },
        picker = {
            enabled = true,
            sources = {
                explorer = {
                    layout = { preset = "sidebar", preview = false }
                },
            },
        },

        terminal = {
            enabled = true,
            win = {
                position = "bottom",
                height = 0.3,
                border = "rounded",
                wo = {
                    winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder",
                },
            },
        },
    },
}
