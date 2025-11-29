return {
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  config = function()
    local db = require("dashboard")

    db.setup({
      theme = "hyper", -- choose 'hyper' theme
      config = {
        header = {
          "██╗  ██╗███████╗███╗   ██╗███████╗██╗   ██╗██╗███╗   ███╗",
          "██║  ██║██╔════╝████╗  ██║██╔════╝██║   ██║██║████╗ ████║",
          "███████║█████╗  ██╔██╗ ██║█████╗  ██║   ██║██║██╔████╔██║",
          "██╔══██║██╔══╝  ██║╚██╗██║██╔══╝  ╚██╗ ██╔╝██║██║╚██╔╝██║",
          "██║  ██║███████╗██║ ╚████║███████╗ ╚████╔╝ ██║██║ ╚═╝ ██║",
          "╚═╝  ╚═╝╚══════╝╚═╝  ╚═══╝╚══════╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
          "",
          "Welcome to HenryVim!",
        },
        center = {
          { icon = "  ", desc = "Recently opened files", action = "Telescope oldfiles", shortcut = "r" },
          { icon = "  ", desc = "Find file", action = "Telescope find_files", shortcut = "f" },
          { icon = "  ", desc = "File explorer", action = "NvimTreeToggle", shortcut = "e" },
          { icon = "  ", desc = "Find word", action = "Telescope live_grep", shortcut = "w" },
        },
        footer = {
          "🚀 Happy Hacking with HenryVim!",
        },
      },
    })
  end,
  dependencies = { { "nvim-tree/nvim-web-devicons" } },
}
