return {
  {
    "sainnhe/sonokai",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.sonokai_transparent_background = 1
      vim.g.sonokai_enable_italic = 1
      vim.g.sonokai_style = "andromeda"

      -- ВАЖНО: объявить до vim.cmd.colorscheme, иначе событие уже пройдёт
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "sonokai",
        callback = function()
          -- плавающие окна (LazyGit, hover, меню) без серого фона
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
        end,
      })

      vim.cmd.colorscheme("sonokai")
    end,
  },
}
