return {
  ["neanias/everforest-nvim"] = {
    config = function()
      require("everforest").setup({
        background = "medium",
        transparent_background_level = 0.8,
      })
    end,
  },
}

