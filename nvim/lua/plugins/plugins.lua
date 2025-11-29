-- plugins.lua
-- LazyVim minimalist plugins for Python, Django, TypeScript, Rust, C++

return {
  -- Treesitter for syntax highlighting and indentation

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
    config = function()
      local ok, ts_configs = pcall(require, "nvim-treesitter.configs")
      if not ok then
        return
      end

      ts_configs.setup({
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
          "sql",
        },
        highlight = { enable = true },
        indent = { enable = true },
        -- optional extras
        auto_install = true, -- automatically install missing parsers
        incremental_selection = { enable = true },
        playground = { enable = true },
        fold = { enable = true },
      })
    end,
  },

  -- Telescope for fuzzy finding
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      {
        "<leader>rt",
        function()
          require("telescope.builtin").find_files({ default_text = "Cargo.toml" })
        end,
        desc = "Open Cargo.toml",
      },
      {
        "<leader>rm",
        function()
          require("telescope.builtin").find_files({ default_text = "main.rs" })
        end,
        desc = "Open main.rs",
      },
    },
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = { "node_modules", "venv" },
        },
      })
    end,
  },

  -- WakaTime for coding metrics
  {
    "wakatime/vim-wakatime",
    event = "BufRead",
  },

  -- Lualine statusline with WakaTime time every 30 minutes
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    config = function()
      local function wakatime_status()
        local f = io.open(os.getenv("HOME") .. "/.wakatime-cli/.wakatime-last", "r")
        if f then
          local time = f:read("*a")
          f:close()
          return "WakaTime: " .. time
        end
        return ""
      end

      require("lualine").setup({
        sections = { lualine_c = { wakatime_status, "filename" } },
        options = { theme = "auto", section_separators = "", component_separators = "" },
      })

      vim.defer_fn(function()
        vim.cmd("redrawstatus")
      end, 1800000)
    end,
  },

  -- OpenCode AI plugin (example placeholder, adjust if needed)
  {
    "jackMort/ChatGPT.nvim",
    cmd = "ChatGPT",
    config = function()
      require("chatgpt").setup()
    end,
  },

  -- Optional: Git signs
  { "lewis6991/gitsigns.nvim", event = "BufRead" },

  -- Optional: Commenting
  { "numToStr/Comment.nvim", keys = { "gc", "gb" }, config = true },

  -- Optional: Surround text easily
  { "kylechui/nvim-surround", keys = { "ys", "ds", "cs" }, config = true },

  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })

      -- LSP setup for Python, Rust, C++
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Python
      require("lspconfig").pyright.setup({ capabilities = capabilities })
      -- Rust
      require("lspconfig").rust_analyzer.setup({ capabilities = capabilities })
      -- C++
      require("lspconfig").clangd.setup({ capabilities = capabilities })
    end,
  },

  {
    "nvim-pack/nvim-spectre",
    keys = {
      { "<leader>sr", ":lua require('spectre').open()<CR>", desc = "Search and Replace" },
    },
    config = function()
      require("spectre").setup({
        color_devicons = true,
        open_cmd = "vsplit",
        mapping = {
          ["toggle_line"] = {
            map = "dd",
            cmd = "<cmd>lua require('spectre').toggle_line()<CR>",
            desc = "toggle current item",
          },
          ["enter_file"] = {
            map = "<CR>",
            cmd = "<cmd>lua require('spectre.actions').select_entry()<CR>",
            desc = "goto current file",
          },
        },
      })
    end,
  },

  -- GitHub Copilot (official Vim plugin)
  {
    "github/copilot.vim",
    event = "InsertEnter",
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.api.nvim_set_keymap("i", "<C-j>", 'copilot#Accept("<CR>")', { expr = true, silent = true })
      vim.api.nvim_set_keymap("i", "<C-n>", "copilot#Next()", { expr = true, silent = true })
      vim.api.nvim_set_keymap("i", "<C-p>", "copilot#Previous()", { expr = true, silent = true })
      vim.api.nvim_set_keymap("i", "<C-e>", "copilot#Dismiss()", { expr = true, silent = true })
    end,
  },

  -- Copilot Chat for interactive AI conversations
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "canary",
    dependencies = {
      { "github/copilot.vim" },
      { "nvim-lua/plenary.nvim" },
    },
    cmd = {
      "CopilotChat",
      "CopilotChatOpen",
      "CopilotChatClose",
      "CopilotChatToggle",
      "CopilotChatExplain",
      "CopilotChatReview",
      "CopilotChatFix",
      "CopilotChatOptimize",
      "CopilotChatDocs",
      "CopilotChatTests",
    },
    config = function()
      require("CopilotChat").setup({
        debug = false,
        prompts = {
          Explain = "Explain how this code works.",
          Review = "Review this code and provide suggestions.",
          Tests = "Write tests for this code.",
          Refactor = "Refactor this code to improve its clarity and readability.",
          FixCode = "Fix the bugs in this code.",
          BetterNamings = "Provide better names for the following variables and functions.",
          Documentation = "Write documentation for this code.",
          SwaggerApiDocs = "Write Swagger API documentation for this code.",
          SwaggerJsDocs = "Write JSDoc annotations for this code.",
        },
      })
    end,
  },

  -- CodeCompanion.nvim - Claude and OpenAI integration
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope.nvim",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    config = function()
      require("codecompanion").setup({
        adapters = {
          anthropic = require("codecompanion.adapters").use("anthropic", {
            env = {
              api_key = "ANTHROPIC_API_KEY",
            },
          }),
          openai = require("codecompanion.adapters").use("openai", {
            env = {
              api_key = "OPENAI_API_KEY",
            },
          }),
        },
        strategies = {
          chat = "anthropic",
          inline = "anthropic",
        },
      })
    end,
  },

  -- Avante.nvim - Cursor-like AI code editing
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    build = "make",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("avante").setup({
        provider = "claude", -- can be "claude", "openai", "copilot"
        providers = {
          claude = {
            endpoint = "https://api.anthropic.com",
            model = "claude-sonnet-4-5-20250929",
            extra_request_body = {
              temperature = 0,
              max_tokens = 4096,
            },
          },
          openai = {
            endpoint = "https://api.openai.com/v1",
            model = "gpt-4o",
            extra_request_body = {
              temperature = 0,
              max_tokens = 4096,
            },
          },
        },
        behaviour = {
          auto_suggestions = false,
          auto_set_highlight_group = true,
          auto_set_keymaps = true,
          auto_apply_diff_after_generation = false,
          support_paste_from_clipboard = false,
        },
        mappings = {
          ask = "<leader>aa",
          edit = "<leader>ae",
          refresh = "<leader>ar",
        },
      })
    end,
  },
  {
    "gisketch/triforce.nvim",
    dependencies = {
      "nvzone/volt",
    },
    config = function()
      require("triforce").setup({
        -- Optional: Add your configuration here
        keymap = {
          show_profile = "<leader>tp", -- Open profile with <leader>tp
        },
      })
    end,
  },
  {
    "iamcco/markdown-preview.nvim",
    run = "cd app && npm install", -- installs dependencies
    ft = "markdown", -- load only for markdown files
  },
  {
    "kawre/leetcode.nvim",
    build = ":TSUpdate html", -- if you have `nvim-treesitter` installed
    dependencies = {
      -- include a picker of your choice, see picker section for more details
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      -- configuration goes here
    },
  },
}
