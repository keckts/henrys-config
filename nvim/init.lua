-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.keymaps")
require("config.nvim-treesitter")
require("config.autocmds")

-- Set up Catppuccin
vim.g.catppuccin_flavour = "mocha" -- latte, frappe, macchiato, mocha

require("catppuccin").setup({
  -- Optional: customize styles
  integrations = {
    cmp = true,
    gitsigns = true,
    telescope = true,
    -- add other plugins here
  },
})

-- Set colorscheme
vim.cmd([[colorscheme catppuccin]])

-- Add to init.lua or create a new file in lua/config/
vim.diagnostic.config({
  virtual_text = false, -- Show error text at end of line
  signs = true, -- Show signs in gutter
  underline = true, -- Enable the squiggly underlines!
  update_in_insert = false,
  severity_sort = true,
})
