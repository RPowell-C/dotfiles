-- settings

--line numbers
vim.opt.nu = true
vim.opt.relativenumber = true
--indents
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
--misc
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.scrolloff = 16
--searches
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
--autcommands
vim.api.nvim_create_autocmd("ExitPre", {
    group = vim.api.nvim_create_augroup("Exit", { clear = true }),
    command = "set guicursor=a:ver90",
    desc = "set cursor back to beam when leaving"
})


--colorscheme
vim.cmd("colorscheme kanagawa-wave")

vim.notify = require("notify")
