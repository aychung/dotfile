return {
  {
    "stevearc/oil.nvim",
    opts = {},
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    lazy = false,
    keys = {
      { "<leader>t", "<CMD>Oil<CR>", desc = "Oil" },
    },
  },
}
