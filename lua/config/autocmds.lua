local function explorer_colors()
  vim.api.nvim_set_hl(0, "SnacksPickerDirectory", { link = "Normal" })

  vim.api.nvim_set_hl(0, "SnacksPickerGitStatusUntracked", { fg = "#a6e3a1" })
end

explorer_colors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = explorer_colors })
