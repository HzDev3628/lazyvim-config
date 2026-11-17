local folder = vim.fn.nr2char(0xf07b) -- Nerd Font

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- .env, .gitignore, .turbo
            ignored = true, -- node_modules, dist
          },
        },
      },
    },
  },

  -- folders color --
  {
    "nvim-mini/mini.icons",
    opts = {
      directory = {
        src = { glyph = folder, hl = "MiniIconsGreen" },
        routers = { glyph = folder, hl = "MiniIconsGreen" },
        features = { glyph = folder, hl = "MiniIconsGreen" },
        drizzle = { glyph = folder, hl = "MiniIconsGreen" },
        db = { glyph = folder, hl = "MiniIconsYellow" },
        lib = { glyph = folder, hl = "MiniIconsYellow" },
        components = { glyph = folder, hl = "MiniIconsYellow" },
        middleware = { glyph = folder, hl = "MiniIconsPurple" },
        context = { glyph = folder, hl = "MiniIconsCyan" },
        public = { glyph = folder, hl = "MiniIconsAzure" },
        [".turbo"] = { glyph = folder, hl = "MiniIconsAzure" },
        dist = { glyph = folder, hl = "MiniIconsRed" },
        node_modules = { glyph = folder, hl = "MiniIconsGreen" },
      },
    },
  },
}
