-- Set diagnostics provider: "rust-analyzer" or "bacon-ls"
local diagnostics = "rust-analyzer"

return {
{
  "Saecki/crates.nvim",
  event = { "BufRead Cargo.toml" },
  opts = {
    completion = {
      crates = {
        enabled = true,
      },
    },
    lsp = {
      enabled = true,
      actions = true,
      completion = true,
      hover = true,
    },
    popup = {
      autofocus = true,
      hide_on_select = false,
      border = "rounded",
    },
    null_ls = {
      enabled = true,
      name = "crates.nvim",
    },
  },
  keys = {
    { "<leader>rct", "<cmd>Crates toggle<cr>", desc = "Toggle Crates" },
    { "<leader>rcr", "<cmd>Crates reload<cr>", desc = "Reload Crates" },
    { "<leader>rcv", "<cmd>Crates show_versions_popup<cr>", desc = "Show Versions" },
    { "<leader>rcf", "<cmd>Crates show_features_popup<cr>", desc = "Show Features" },
    { "<leader>rcd", "<cmd>Crates show_dependencies_popup<cr>", desc = "Show Dependencies" },
    { "<leader>rcu", "<cmd>Crates update_crate<cr>", desc = "Update Crate" },
    { "<leader>rca", "<cmd>Crates update_all_crates<cr>", desc = "Update All Crates" },
    { "<leader>rcU", "<cmd>Crates upgrade_crate<cr>", desc = "Upgrade Crate" },
    { "<leader>rcA", "<cmd>Crates upgrade_all_crates<cr>", desc = "Upgrade All Crates" },
    { "<leader>rcx", "<cmd>Crates expand_plain_crate_to_inline_table<cr>", desc = "Expand to Inline" },
    { "<leader>rcX", "<cmd>Crates extract_crate_into_table<cr>", desc = "Extract to Table" },
    { "<leader>rcH", "<cmd>Crates open_homepage<cr>", desc = "Open Homepage" },
    { "<leader>rcR", "<cmd>Crates open_repository<cr>", desc = "Open Repository" },
    { "<leader>rcD", "<cmd>Crates open_documentation<cr>", desc = "Open Documentation" },
    { "<leader>rcC", "<cmd>Crates open_crates_io<cr>", desc = "Open crates.io" },
  },
},

{
  "mrcjkb/rustaceanvim",
  ft = { "rust" },
  opts = {
    server = {
      on_attach = function(_, bufnr)
        vim.keymap.set("n", "<leader>cR", function()
          vim.cmd.RustLsp("codeAction")
        end, { desc = "Code Action", buffer = bufnr })
        vim.keymap.set("n", "<leader>dr", function()
          vim.cmd.RustLsp("debuggables")
        end, { desc = "Rust Debuggables", buffer = bufnr })
      end,
      default_settings = {
        -- rust-analyzer language server configuration
        ["rust-analyzer"] = {
          cargo = {
            allFeatures = true,
            loadOutDirsFromCheck = true,
            buildScripts = {
              enable = true,
            },
          },
          -- Add clippy lints for Rust if using rust-analyzer
          checkOnSave = diagnostics == "rust-analyzer",
          -- Enable diagnostics if using rust-analyzer
          diagnostics = {
            enable = diagnostics == "rust-analyzer",
          },
          procMacro = {
            enable = true,
          },
          files = {
            exclude = {
              ".direnv",
              ".git",
              ".jj",
              ".github",
              ".gitlab",
              "bin",
              "node_modules",
              "target",
              "venv",
              ".venv",
            },
            -- Avoid Roots Scanned hanging, see https://github.com/rust-lang/rust-analyzer/issues/12613#issuecomment-2096386344
            watcher = "client",
          },
          -- Inline type hints and parameter hints
          inlayHints = {
            bindingModeHints = {
              enable = false,
            },
            chainingHints = {
              enable = true,
            },
            closingBraceHints = {
              enable = true,
              minLines = 25,
            },
            closureReturnTypeHints = {
              enable = "never",
            },
            lifetimeElisionHints = {
              enable = "never",
              useParameterNames = false,
            },
            maxLength = 25,
            parameterHints = {
              enable = true,
            },
            reborrowHints = {
              enable = "never",
            },
            renderColons = true,
            typeHints = {
              enable = true,
              hideClosureInitialization = false,
              hideNamedConstructor = false,
            },
          },
        },
      },
    },
  },
  config = function(_, opts)
    if LazyVim.has("mason.nvim") then
      local codelldb = vim.fn.exepath("codelldb")
      local codelldb_lib_ext = io.popen("uname"):read("*l") == "Linux" and ".so" or ".dylib"
      local library_path = vim.fn.expand("$MASON/packages/codelldb/extension/lldb/lib/liblldb" .. codelldb_lib_ext)
      opts.dap = {
        adapter = require("rustaceanvim.config").get_codelldb_adapter(codelldb, library_path),
      }
    end
    vim.g.rustaceanvim = vim.tbl_deep_extend("keep", vim.g.rustaceanvim or {}, opts or {})
    if vim.fn.executable("rust-analyzer") == 0 then
      LazyVim.error(
        "**rust-analyzer** not found in PATH, please install it.\nhttps://rust-analyzer.github.io/",
        { title = "rustaceanvim" }
      )
    end
  end,
},

{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      bacon_ls = {
        enabled = diagnostics == "bacon-ls",
      },
      rust_analyzer = { enabled = false },
      taplo = {
        keys = {
          {
            "K",
            function()
              if vim.fn.expand("%:t") == "Cargo.toml" and require("crates").popup_available() then
                require("crates").show_popup()
              else
                vim.lsp.buf.hover()
              end
            end,
            desc = "Show Crate Documentation",
          },
        },
      },
    },
  },
},

-- Better Rust syntax highlighting and code folding
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    if type(opts.ensure_installed) == "table" then
      vim.list_extend(opts.ensure_installed, { "rust", "ron", "toml" })
    end
  end,
},

-- Rust testing support
{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "rouge8/neotest-rust",
  },
  opts = {
    adapters = {
      ["neotest-rust"] = {},
    },
  },
},

}
