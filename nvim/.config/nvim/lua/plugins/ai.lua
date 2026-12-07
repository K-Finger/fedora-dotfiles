return {
  -- inline diffs for CodeCompanion edits (accept/reject hunks)
  {
    "nvim-mini/mini.diff",
    version = false,
    event = "VeryLazy",
    opts = {
      view = { style = "sign" },
    },
  },

  -- AI coding companion
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.diff",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions", "CodeCompanionCmd" },
    keys = {
      { "<leader>aa", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI actions" },
      { "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "AI chat toggle" },
      { "<leader>ap", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "AI add selection to chat" },
      { "<leader>ai", ":CodeCompanion ", mode = { "n", "v" }, desc = "AI inline prompt" },
    },
    init = function()
      vim.cmd([[cab cc CodeCompanion]])
    end,
    opts = {
      adapters = {
        acp = {
          -- uses Claude subscription: run `claude setup-token`, set CLAUDE_CODE_OAUTH_TOKEN
          claude_code = function()
            return require("codecompanion.adapters").extend("claude_code", {})
          end,
          -- uses ChatGPT subscription login (`codex login`), no API key
          codex = function()
            return require("codecompanion.adapters").extend("codex", {
              defaults = { auth_method = "chat-gpt" },
            })
          end,
        },
      },
      -- ACP adapters only support chat; switch in chat with `ga`
      interactions = {
        chat = {
          adapter = "claude_code",
          -- "ask" = confirm each; "auto" = apply reads/edits/safe cmds, prompt for rest; "yolo" = everything
          -- toggle per chat with `gty`
          tools = { opts = { approval_mode = "ask" } },
        },
      },
      display = {
        diff = { enabled = true, provider = "mini_diff" },
      },
      -- preferences load per task via the repo's AGENTS.md, not injected here
    },
  },

  -- git diff review
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview open" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Diffview close" },
      { "<leader>gV", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview file history" },
    },
    opts = {
      enhanced_diff_hl = true,
    },
  },
}
