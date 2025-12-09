-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.number = true         -- absolute number on current line
vim.opt.relativenumber = true -- relative numbers on all other lines
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"

-- Enable diagnostic virtual text to show error messages inline
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})
