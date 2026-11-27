vim.opt.title = true
vim.opt.scrolloff = 10
vim.opt.inccommand = "split"
vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/dist/*", "*/.next/*" })
vim.opt.splitkeep = "cursor"
vim.opt.mouse = ""
vim.opt.wrap = true
vim.opt.list = true
vim.opt.listchars = { tab = "→ ", trail = "·", extends = "▸", precedes = "◂" }
vim.g.root_spec = { "cwd" }

-- Python
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"
