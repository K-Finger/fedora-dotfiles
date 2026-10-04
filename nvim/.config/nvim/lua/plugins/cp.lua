return {
  -- competitive companion (browser extension integration)
  {
    "xeluxee/competitest.nvim",
    dependencies = "MunifTanjim/nui.nvim",
    config = function()
      require("competitest").setup({
        compile_command = {
          cpp = { exec = "g++", args = { "-O2", "-std=c++17", "$(FNAME)", "-o", "$(FNOEXT)" } },
        },
        run_command = {
          cpp = { exec = "./$(FNOEXT)" },
        },
      })
    end,
    keys = {
      { "<leader>cr", "<cmd>CompetiTest run<cr>", desc = "Run testcases" },
      { "<leader>ca", "<cmd>CompetiTest add_testcase<cr>", desc = "Add testcase" },
      { "<leader>ce", "<cmd>CompetiTest edit_testcase<cr>", desc = "Edit testcase" },
      { "<leader>cd", "<cmd>CompetiTest delete_testcase<cr>", desc = "Delete testcase" },
      { "<leader>cp", "<cmd>CompetiTest receive problem<cr>", desc = "Receive problem" },
    },
  },
}
