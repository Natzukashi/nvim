return {
    {
        'vague-theme/vague.nvim',
        opts = {
            transparent = false,
            bold = true,
            italic = false,
        }
    },

    {
        'LazyVim/LazyVim',
        opts = {
            colorscheme = "vague",
        },
    },

  -- {
  --   "xiyaowong/transparent.nvim",
  --   lazy = false,
  --   config = function()
  --     require("transparent").setup()
  --     require("transparent").clear_prefix("lualine_c")
  --     require("transparent").clear_prefix("lualine_x")
  --   end,
  -- },
}
