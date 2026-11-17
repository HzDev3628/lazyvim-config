return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch" },
      lualine_c = { { "filename", path = 1 }, "diagnostics" },
      lualine_x = { "diff" },
      lualine_y = { "progress", "location" },
      lualine_z = {
        function()
          return vim.fn.nr2char(0xf017) .. " " .. os.date("%d.%m.%Y  %H:%M")
        end,
      },
    }
  end,
}
