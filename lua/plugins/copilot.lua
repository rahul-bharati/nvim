-- ~/.config/nvim/lua/plugins/copilot.lua
return {
  -- Core Copilot client (ghost text + panel + inline suggestions)
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = { enabled = false },  -- we’ll use cmp source instead of ghost text
      panel = { enabled = true },
      filetypes = {
        ["*"] = true,
        markdown = true,
        help = true,
      },
    },
  },

  -- nvim-cmp source for Copilot (integrates suggestions into your completion menu)
  {
    "zbirenbaum/copilot-cmp",
    dependencies = { "zbirenbaum/copilot.lua" },
    config = function()
      require("copilot_cmp").setup()
    end,
  },

  -- Ensure Copilot appears at the top of completion sources
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "zbirenbaum/copilot-cmp" },
    opts = function(_, opts)
      local cmp = require("cmp")
      -- Put Copilot first without losing your existing sources
      opts.sources = cmp.config.sources(
        { { name = "copilot", group_index = 1, priority = 100 } },
        opts.sources or {
          { name = "nvim_lsp" },
          { name = "path" },
          { name = "buffer" },
          { name = "luasnip" },
        }
      )
      -- Optional: accept first completion with <C-l> (like “accept suggestion”)
      opts.mapping = opts.mapping or {}
      opts.mapping["<C-l>"] = cmp.mapping.confirm({ select = true })
      return opts
    end,
  },
}

