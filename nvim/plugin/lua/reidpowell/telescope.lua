local builtin = require('telescope.builtin')
harpoon = require("telescope").load_extension("harpoon")
vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
