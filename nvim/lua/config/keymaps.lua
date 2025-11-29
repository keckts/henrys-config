-- lua/config/keymaps.lua
--
vim.api.nvim_set_keymap("n", "<leader>mp", ":MarkdownPreviewToggle<CR>", { noremap = true, silent = true })
local opts = { noremap = true, silent = true }

-- Leader key
vim.g.mapleader = " "

-- Save and quit
vim.keymap.set("n", "<leader>w", ":w<CR>", opts)
vim.keymap.set("n", "<leader>q", ":q<CR>", opts)

-- Telescope
vim.keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", opts)
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", opts)

-- LSP
vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

-- File Shortcuts
vim.keymap.set("n", "<leader>il", ":e ~/.config/nvim/init.lua<CR>", opts)
vim.keymap.set("n", "<leader>pl", ":e ~/.config/nvim/lua/plugins/plugins.lua<CR>", opts)
vim.keymap.set("n", "<leader>kl", ":e ~/.config/nvim/lua/config/keymaps.lua<CR>", opts)
vim.keymap.set("n", "<leader>gQ", ":e ~/.qutebrowser/config.py<CR>", opts)
vim.keymap.set("n", "<leader>zsh", ":e ~/.zshrc<CR>", opts)
vim.keymap.set("n", "<leader>en", ":e .env<CR>", opts)

-- Copilot shortcuts
vim.keymap.set("n", "<leader>cd", ":Copilot disable<CR>", opts)
vim.keymap.set("n", "<leader>ce", ":Copilot enable<CR>", opts)
vim.keymap.set("n", "<leader>cs", ":Copilot status<CR>", opts)

-- File paste ins
vim.keymap.set(
  "n",
  "<leader>th",
  ":r ~/.config/nvim/templates/html/html_template.html<CR>",
  { noremap = true, silent = true, desc = "Insert HTML Template" }
)
vim.keymap.set(
  "n",
  "<leader>td",
  ":r ~/.config/nvim/templates/html/django_template.html<CR>",
  { noremap = true, silent = true, desc = "Insert HTML Template" }
)

-- ========================
-- AI Plugin Shortcuts
-- ========================

-- GitHub Copilot (copilot.vim)
-- Override default keybindings to use Control instead of Alt
vim.g.copilot_no_tab_map = true -- Disable default Tab mapping

-- Accept suggestion with Control+j (instead of Alt+j)
vim.keymap.set("i", "<C-j>", 'copilot#Accept("\\<CR>")', { expr = true, replace_keycodes = false, silent = true })

-- Navigate suggestions
vim.keymap.set("i", "<C-n>", "<Plug>(copilot-next)", { silent = true })
vim.keymap.set("i", "<C-p>", "<Plug>(copilot-previous)", { silent = true })

-- Dismiss suggestion with Control+e
vim.keymap.set("i", "<C-e>", "<Plug>(copilot-dismiss)", { silent = true })

-- Toggle Copilot panel
vim.keymap.set("n", "<leader>pp", ":Copilot panel<CR>", { desc = "Copilot Panel" })

-- Copilot Chat
vim.keymap.set("n", "<leader>ph", ":CopilotChat<CR>", { desc = "Copilot Chat" })
vim.keymap.set("n", "<leader>pht", ":CopilotChatToggle<CR>", { desc = "Toggle Copilot Chat" })
vim.keymap.set("v", "<leader>phe", ":CopilotChatExplain<CR>", { desc = "Copilot Explain" })
vim.keymap.set("v", "<leader>phr", ":CopilotChatReview<CR>", { desc = "Copilot Review" })
vim.keymap.set("v", "<leader>phf", ":CopilotChatFix<CR>", { desc = "Copilot Fix" })
vim.keymap.set("v", "<leader>pho", ":CopilotChatOptimize<CR>", { desc = "Copilot Optimize" })

-- CodeCompanion (Claude/OpenAI)
vim.keymap.set("n", "<leader>oi", ":CodeCompanion<CR>", { desc = "CodeCompanion Inline" })
vim.keymap.set("n", "<leader>oc", ":CodeCompanionChat<CR>", { desc = "CodeCompanion Chat" })
vim.keymap.set("v", "<leader>oa", ":CodeCompanionActions<CR>", { desc = "CodeCompanion Actions" })
vim.keymap.set("v", "<leader>oe", ":CodeCompanionChat explain this code<CR>", { desc = "Explain Code" })
vim.keymap.set("v", "<leader>or", ":CodeCompanionChat refactor this code<CR>", { desc = "Refactor Code" })
-- Avante (Cursor-like AI editing)
-- Keymaps are auto-set in config:
-- <leader>aa - Ask Avante
-- <leader>ae - Edit with Avante
-- <leader>ar - Refresh Avante

-- Quick AI Help
vim.keymap.set("n", "<leader>ah", function()
  print("AI Shortcuts:")
  print("<C-j> - Accept Copilot | <C-n> Next | <C-p> Prev | <C-e> Dismiss")
  print("<leader>ph - Copilot Chat | <leader>oc - CodeCompanion Chat")
  print("<leader>aa - Avante Ask | <leader>ae - Avante Edit")
end, { desc = "AI Help" })

-- Time Savers
-- reload nvim
vim.keymap.set("n", "<leader>sv", ":source $MYVIMRC<CR>", opts)
-- copy all
vim.keymap.set("n", "<leader>y", ":%y<CR>", opts)
-- delete all
vim.keymap.set("n", "<leader>D", ":%d<CR>", opts)

-- Cool Shortcuts
-- Duplicate line with <leader>d
vim.api.nvim_set_keymap("n", "<leader>d", "yyp", { noremap = true, silent = true })

-- Terminal Keymaps
--
-- shared height for all terminals
local term_height = 20

-- <leader>t1: Bottom full-width terminal
vim.keymap.set("n", "<leader>t1", function()
  vim.cmd("botright split")
  vim.cmd("resize " .. term_height)
  vim.cmd("terminal")
end, {
  noremap = true,
  silent = true,
  desc = "Bottom terminal (height=20)",
})

-- <leader>t2: Bottom-left terminal (side-by-side)
vim.keymap.set("n", "<leader>t2", function()
  vim.cmd("botright split") -- create bottom area
  vim.cmd("resize " .. term_height)
  vim.cmd("vsplit") -- left column
  vim.cmd("terminal")
end, {
  noremap = true,
  silent = true,
  desc = "Bottom-left terminal (height=20)",
})

-- <leader>t3: Bottom-right terminal (side-by-side)
vim.keymap.set("n", "<leader>t3", function()
  vim.cmd("botright split") -- create bottom area
  vim.cmd("resize " .. term_height)
  vim.cmd("vsplit") -- left side first
  vim.cmd("wincmd l") -- move to right column
  vim.cmd("terminal")
end, {
  noremap = true,
  silent = true,
  desc = "Bottom-right terminal (height=20)",
})

vim.keymap.set("n", "<leader>tr", ":rightbelow vertical 40split | terminal<CR>", opts)
-- Toggle terminal in normal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", opts)

-- Essential / Useful Keymaps

-- Move between splits easily
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- Resize splits with arrow keys
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", opts)
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Quick buffer navigation
vim.keymap.set("n", "<S-l>", ":bnext<CR>", opts)
vim.keymap.set("n", "<S-h>", ":bprevious<CR>", opts)

-- Really cool / fun
-- Clear search highlights
vim.keymap.set("n", "<leader>nh", ":nohlsearch<CR>", opts)
-- Open current file in browser (HTML/JS preview)
vim.keymap.set("n", "<leader>ob", ":!open %<CR>", opts) -- macOS specific
-- Quick comment toggle (requires Comment.nvim)
vim.keymap.set("n", "<leader>/", ":lua require('Comment.api').toggle.linewise.current()<CR>", opts)
vim.keymap.set("v", "<leader>/", ":lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>", opts)

-- Spectre (Search and Replace)
vim.keymap.set("n", "<leader>sr", ":lua require('spectre').open()<CR>", { desc = "Search & Replace" })

vim.keymap.set("n", "<leader>vt", function()
  vim.cmd("vert 40split | terminal")
end, { desc = "Open vertical terminal 40 columns wide" })

-- Map Ctrl+E to save and run Rust
vim.api.nvim_set_keymap("n", "<C-e>", ":w<CR>:!cargo run<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>rcu", function()
  require("crates").upgrade_all_crates()
end, { desc = "Upgrade all crates" })

vim.keymap.set("n", "<leader>rcU", function()
  require("crates").upgrade_all_crates(true)
end, { desc = "Upgrade all crates including breaking" })

-- Map <leader>p to prepend 'pub ' to each selected line
vim.api.nvim_set_keymap("v", "<leader>pub", [[:s/^/pub /<CR>]], { noremap = true, silent = true })
