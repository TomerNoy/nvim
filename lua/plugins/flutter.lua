return {
  -- Flutter tools (hot reload, devices, run, etc.)
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    opts = {
      flutter_lookup_cmd = "which flutter",
      widget_guides = { enabled = true },
      closing_tags = { highlight = "Comment", prefix = "// " },
      dev_log = { enabled = true, open_cmd = "tabedit" },
      lsp = {
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
        },
      },
    },
    keys = {
      { "<leader>cF", "<cmd>FlutterRun<cr>", desc = "Flutter Run" },
      { "<leader>cFr", "<cmd>FlutterHotReload<cr>", desc = "Flutter Hot Reload" },
      { "<leader>cFR", "<cmd>FlutterHotRestart<cr>", desc = "Flutter Hot Restart" },
      { "<leader>cFd", "<cmd>FlutterDevices<cr>", desc = "Flutter Devices" },
      { "<leader>cFq", "<cmd>FlutterQuit<cr>", desc = "Flutter Quit" },
      { "<leader>cFo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter Outline" },
    },
  },

  -- Dart treesitter parser
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "dart" })
    end,
  },

  -- Dart formatter via mason
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "dart-debug-adapter" })
    end,
  },
}
