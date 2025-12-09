return {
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
}
