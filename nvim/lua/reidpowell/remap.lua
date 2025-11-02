-- all of my keymaps and keybinds for this

local builtin = require('telescope.builtin')
harpoon = require("telescope").load_extension("harpoon")
local mark = require('harpoon.mark')
local ui = require('harpoon.ui')

vim.g.mapleader = " "
--Neotree
vim.keymap.set("n", "<leader>pv", vim.cmd.Neotree)
--Undotree
vim.keymap.set('n', '<leader>u', vim.cmd.Atone)
--folds
vim.keymap.set('n', '<leader><leader>', vim.cmd.foldopen)
vim.keymap.set('n', '<leader>j', vim.cmd.foldclose)
--livegrep
vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
-- remaps for autocompletion won't be in this file, they're in cmp.lua

-- harpoon (primagean my beloved)
vim.keymap.set('n', '<leader>m', mark.add_file)
vim.keymap.set('n', '<leader>h', ui.toggle_quick_menu)
vim.keymap.set('n', 'C-m', mark.rm_file)


-- these two commands are pure witchcraft and I use them the most outside of neotree
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")

