-- SQL support: LSP, formatting with uppercase keywords, and treesitter
return {
  -- Conform for SQL formatting with uppercase keywords
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        sql = { "sql_formatter" },
      },
      formatters = {
        sql_formatter = {
          command = "sql-formatter",
          args = { "--language", "sql", "--config", vim.fn.stdpath("config") .. "/sql-formatter.json" },
        },
      },
    },
  },

  -- SQL LSP for code suggestions
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sqls = {},
      },
    },
  },
}
