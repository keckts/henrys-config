# LazyVim Customization Guide

## Overview
This guide covers best practices, recommendations, and potential issues for customizing your LazyVim configuration.

## File Structure

### Recommended Structure
```
~/.config/nvim/
├── init.lua                    # Main entry point
├── lazy-lock.json              # Plugin version lock file
├── lua/
│   ├── config/
│   │   ├── autocmds.lua       # Auto commands
│   │   ├── keymaps.lua        # Key mappings
│   │   ├── lazy.lua           # Lazy.nvim bootstrap
│   │   └── options.lua        # Vim options
│   └── plugins/
│       ├── plugins.lua        # Main plugin definitions
│       ├── lsp.lua            # LSP configurations (optional)
│       ├── dap.lua            # Debugger configs (optional)
│       └── ui.lua             # UI plugins (optional)
```

### Current Structure Issues
Your current setup has all plugins in a single `plugins.lua` file, which is fine for small configs but can become unwieldy.

## Fixed Issues

### Treesitter Configuration
**Previous Issue**: `lazy = true` caused treesitter to load too late, resulting in module not found errors.

**Fix Applied**: Changed to event-based loading:
```lua
event = { "BufReadPost", "BufNewFile" },
cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
```

**Why This Works**: Event-based loading ensures treesitter loads when you open a file, not just lazily whenever Neovim decides.

## Plugin Recommendations

### Essential Language Support

#### Python Development
```lua
-- LSP
{
  "neovim/nvim-lspconfig",
  config = function()
    require("lspconfig").pyright.setup({})
    -- or ruff_lsp for faster performance
    require("lspconfig").ruff_lsp.setup({})
  end,
}

-- Debugging
{
  "mfussenegger/nvim-dap",
  dependencies = {
    "mfussenegger/nvim-dap-python",
  },
  config = function()
    require("dap-python").setup("~/.virtualenvs/debugpy/bin/python")
  end,
}

-- Virtual environment detection
{
  "linux-cultist/venv-selector.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  opts = {
    name = { "venv", ".venv", "env", ".env" },
  },
}
```

#### TypeScript/JavaScript
```lua
{
  "neovim/nvim-lspconfig",
  config = function()
    require("lspconfig").ts_ls.setup({})
    -- or use typescript-tools for better performance
  end,
}

{
  "pmizio/typescript-tools.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
  opts = {},
}
```

#### Rust
```lua
{
  "mrcjkb/rustaceanvim",
  version = "^4",
  ft = { "rust" },
}
```

#### C/C++
```lua
{
  "neovim/nvim-lspconfig",
  config = function()
    require("lspconfig").clangd.setup({})
  end,
}
```

### Code Quality & Formatting

```lua
-- Auto-formatting
{
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      python = { "black", "isort" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      rust = { "rustfmt" },
      cpp = { "clang-format" },
    },
    format_on_save = { timeout_ms = 500, lsp_fallback = true },
  },
}

-- Linting
{
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")
    lint.linters_by_ft = {
      python = { "ruff" },
      javascript = { "eslint_d" },
      typescript = { "eslint_d" },
    }
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}
```

### Completion Engine

```lua
{
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    local cmp = require("cmp")
    cmp.setup({
      snippet = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
      }, {
        { name = "buffer" },
      }),
    })
  end,
}
```

### File Explorer

```lua
{
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
  },
  opts = {
    filesystem = {
      follow_current_file = { enabled = true },
      hijack_netrw_behavior = "open_current",
    },
  },
}
```

## Common Issues & Solutions

### Issue 1: Slow Startup
**Symptom**: Neovim takes several seconds to start.

**Solutions**:
1. Use lazy loading extensively with `event`, `cmd`, `ft`, `keys`
2. Profile startup: `:Lazy profile`
3. Disable unused plugins
4. Use `lazy = true` only when combined with other lazy-load triggers

### Issue 2: LSP Not Attaching
**Symptom**: No completions, diagnostics, or hover information.

**Debug Steps**:
```vim
:LspInfo              " Check which LSP servers are attached
:Mason                " Install language servers
:checkhealth lsp      " Diagnose LSP issues
```

**Common Fix**: Install the language server via Mason:
```lua
{
  "williamboman/mason.nvim",
  config = true,
}
{
  "williamboman/mason-lspconfig.nvim",
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = { "pyright", "ts_ls", "rust_analyzer", "clangd" },
    })
  end,
}
```

### Issue 3: Treesitter Highlighting Not Working
**Symptom**: No syntax highlighting or poor highlighting.

**Solutions**:
1. Install parsers: `:TSInstall <language>`
2. Check health: `:checkhealth nvim-treesitter`
3. Ensure event-based loading (already fixed in your config)
4. Add more parsers to `ensure_installed`

### Issue 4: Telescope Not Finding Files
**Symptom**: Empty results or missing files.

**Solutions**:
1. Install `ripgrep` and `fd`: `brew install ripgrep fd`
2. Check ignored patterns in your config
3. Use `:Telescope find_files hidden=true` for hidden files

### Issue 5: WakaTime Not Tracking
**Symptom**: No time tracking data.

**Solutions**:
1. Run `:WakaTimeApiKey` and enter your API key
2. Check `~/.wakatime.cfg` exists
3. Ensure plugin loads on `BufRead` (already configured)

## Performance Optimization

### Lazy Loading Best Practices

```lua
-- Load on event (file operations)
event = { "BufReadPost", "BufNewFile" }

-- Load on command
cmd = { "CommandName" }

-- Load on filetype
ft = { "python", "javascript" }

-- Load on keymap
keys = {
  { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
}

-- Defer loading
priority = 1000  -- Load before other plugins (for colorschemes)
```

### Recommended Lazy Loading for Your Plugins

```lua
-- Current: lazy = true (too lazy!)
-- Better approaches:

-- Treesitter (DONE)
event = { "BufReadPost", "BufNewFile" }

-- Telescope
cmd = "Telescope",
keys = {
  { "<leader>ff", "<cmd>Telescope find_files<cr>" },
  { "<leader>fg", "<cmd>Telescope live_grep<cr>" },
}

-- WakaTime (DONE - event = "BufRead" is good)

-- Lualine (DONE - event = "VeryLazy" is good)

-- ChatGPT (DONE - cmd = "ChatGPT" is good)

-- Gitsigns (DONE - event = "BufRead" is good)

-- Comment.nvim (DONE - keys is good)

-- nvim-surround (DONE - keys is good)
```

## Keybindings Recommendations

Create `lua/config/keymaps.lua`:

```lua
local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Better window navigation
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Resize windows
keymap("n", "<C-Up>", ":resize +2<CR>", opts)
keymap("n", "<C-Down>", ":resize -2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Better indenting
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Move text up and down
keymap("v", "J", ":m '>+1<CR>gv=gv", opts)
keymap("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Telescope
keymap("n", "<leader>ff", "<cmd>Telescope find_files<cr>", opts)
keymap("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", opts)
keymap("n", "<leader>fb", "<cmd>Telescope buffers<cr>", opts)

-- LSP
keymap("n", "gd", vim.lsp.buf.definition, opts)
keymap("n", "gr", vim.lsp.buf.references, opts)
keymap("n", "K", vim.lsp.buf.hover, opts)
keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
```

## Options Recommendations

Create `lua/config/options.lua`:

```lua
local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true

-- Behavior
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.swapfile = false
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300

-- Splits
opt.splitbelow = true
opt.splitright = true
```

## Django-Specific Recommendations

```lua
-- Django template support
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    vim.list_extend(opts.ensure_installed, {
      "htmldjango",
    })
  end,
}

-- Python path for Django projects
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    -- Auto-detect Django projects
    if vim.fn.filereadable("manage.py") == 1 then
      vim.env.DJANGO_SETTINGS_MODULE = "config.settings"
    end
  end,
})
```

## Debugging Tips

```vim
:Lazy                 " Manage plugins
:Lazy sync            " Update plugins
:checkhealth          " Check Neovim health
:checkhealth lazy     " Check Lazy.nvim
:messages             " View error messages
:Lazy profile         " Profile startup time
:LspInfo              " LSP status
:TSInstallInfo        " Treesitter status
```

## Next Steps

1. **Restart Neovim** to apply the treesitter fix
2. **Run `:Lazy sync`** to ensure all plugins are installed
3. **Run `:checkhealth`** to identify any issues
4. **Consider splitting plugins.lua** into multiple files as your config grows
5. **Add LSP support** with Mason for better language support
6. **Configure keybindings** in a separate keymaps.lua file

## Resources

- LazyVim docs: https://www.lazyvim.org/
- Lazy.nvim: https://github.com/folke/lazy.nvim
- Treesitter: https://github.com/nvim-treesitter/nvim-treesitter
- LSP config: https://github.com/neovim/nvim-lspconfig
- Mason: https://github.com/williamboman/mason.nvim
