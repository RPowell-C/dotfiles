local lspconfig = require('lspconfig')
lspconfig.pylsp.setup {
    settings = {
        pylsp = {
            plugins = {
                pycodestyle = {
                    ignore = {'W391'},
                    maxLineLength = 100
                }
            }
        }
    }
}


lspconfig.lua_ls.setup{}
lspconfig.ts_ls.setup{}
lspconfig.tailwindcss.setup{}


vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = true,
    severity_sort = false,
})
