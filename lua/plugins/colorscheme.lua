return {
    {
        'vague-theme/vague.nvim',
        config = function ()
           require("vague").setup({
               transparent = true,
               bold = true,
               italic = true,
           })
           vim.cmd.colorscheme ('vague')
        end
    },
    -- {
    --     'sainnhe/gruvbox-material',
    --     lazy = false,
    --     priority = 1000,
    --     config = function()
    --         vim.g.gruvbox_material_foreground = "original"
    --         vim.g.gruvbox_material_enable_italic = true
    --         vim.g.gruvbox_material_transparent_background = 2
    --         vim.cmd.colorscheme 'gruvbox-material'
    --     end,
    -- },
    -- {
    --     'xiyaowong/transparent.nvim',
    --     lazy = false,
    --     config = function()
    --         require('transparent').setup()
    --         -- require('transparent').clear_prefix 'lualine_c'
    --         -- require('transparent').clear_prefix 'lualine_x'
    --     end,
    -- },
}
