-- configure my lsp here

vim.lsp.config('pylsp', {
    settings = {
        pylsp = {
            plugins = {
                pycodestyle = {
                    ignore = {'W391', 'E501'},
                    maxLineLength = 100
                }
            }
        }
    },
})


vim.lsp.enable('lua_ls')
vim.lsp.enable('ts_ls')
vim.lsp.enable('tailwindcss')


vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    underline = true,
    update_in_insert = true,
    severity_sort = false,
})
