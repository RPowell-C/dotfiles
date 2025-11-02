-- This is the coolest undotree, I'm unsure if I need to keep undotree or not

require('atone').setup({
    layout = {
        direction = "left",
        width = 0.3,
    },
    diff_cur_node = {
        enabled = true,
        split_percent = 0.3,
    },
    auto_attach = {
        enabled = true,
        excluded_ft = { "oil" },
    },
    keymaps = {
        tree = {
            quit = {"<leader>", "q" },
            next_node = "j",
            pre_node = "k",
            undo_to = "<CR>",
        },
        auto_diff = {
            quit = { "<C-c>", "q" },
        },
        },

        ui = {
            border = "single",
        },
    })
