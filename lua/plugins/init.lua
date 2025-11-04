return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

   {
    "neanias/everforest-nvim",
    name = "everforest",
    priority = 1000,      -- load before other UI plugins
    lazy = false,         -- load at startup
    config = function()
      require("everforest").setup({
        background = "soft",             -- "hard", "medium", "soft"
        transparent_background_level = 1,  -- 0..2
        italics = true,
        disable_italic_comments = false,
        ui_contrast = "low",              -- "low", "high"
        dim_inactive_windows = false,
      })
      vim.cmd.colorscheme("everforest")
    end,
  },

  -- test new blink
   { import = "nvchad.blink.lazyspec" },

   {
   	"nvim-treesitter/nvim-treesitter",
   	opts = {
   		ensure_installed = {
 			"vim", "lua", "vimdoc",
        "html", "css"
   		},
   	},
   },
}
