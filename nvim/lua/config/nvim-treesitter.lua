-- ~/.config/nvim/lua/config/nvim-treesitter.lua
local ok, ts_configs = pcall(require, "nvim-treesitter.configs")
if not ok then
  return
end

ts_configs.setup({
  -- Parsers to install automatically
  ensure_installed = {
    "python",
    "javascript",
    "typescript",
    "rust",
    "cpp",
    "html",
    "css",
    "lua",
    "vim",
    "vimdoc",
    "markdown",
    "markdown_inline",
  },

  -- Highlighting
  highlight = {
    enable = true, -- enable treesitter-based syntax highlighting
    additional_vim_regex_highlighting = false,
  },

  -- Fenced code block languages
  rainbow = {
    enable = true,
    extended_mode = true, -- highlight non-bracket delimiters
  },

  -- Indentation
  indent = {
    enable = true,
  },

  -- Incremental selection (expand/contract selection)
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "gnn", -- start selection
      node_incremental = "grn", -- increment to next node
      scope_incremental = "grc", -- increment to scope
      node_decremental = "grm", -- decrement node
    },
  },

  -- Playground for inspecting syntax trees
  playground = {
    enable = true,
    disable = {},
    updatetime = 25, -- Debounced time for highlighting nodes in ms
    persist_queries = false, -- Keep queries across sessions
  },

  -- Folding based on Treesitter
  fold = {
    enable = true,
  },

  -- Automatically install missing parsers
  auto_install = true,
})
