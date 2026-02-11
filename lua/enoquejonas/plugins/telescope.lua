return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    }
  },
  {
    'nvim-telescope/telescope-ui-select.nvim',
    -- This is your opts table
    config = function()
      require("telescope").setup ({
        extensions = {
        ["ui-select"] = {
        require("telescope.themes").get_dropdown {
      }
    }
  }
})

require("telescope").load_extension("ui-select")
end
  }
}
