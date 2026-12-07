return {
  {
    "OXY2DEV/markview.nvim",
    lazy = false, -- plugin lazy-loads itself; recommended by upstream
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      preview = {
        -- raw text shown on the cursor line in these modes so editing works
        hybrid_modes = { "n", "i" },
        -- only the cursor line goes raw, not the whole table or code block
        linewise_hybrid_mode = true,
      },
      markdown = {
        tables = {
          -- draws top/bottom borders even without blank lines around the table
          use_virt_lines = true,
        },
      },
    },
    keys = {
      { "<leader>um", "<cmd>Markview toggle<cr>", desc = "Toggle Markdown Render" },
      { "<leader>us", "<cmd>Markview splitToggle<cr>", desc = "Toggle Markdown Split Preview" },
    },
  },
}
