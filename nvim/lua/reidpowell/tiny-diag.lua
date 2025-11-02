-- the diagnostics on the line that tells me what what's wrong with my code

require('tiny-inline-diagnostic').setup({
    transparent_bg = true,
    transparent_cursorline = true,
    options = {
        set_arrow_to_diag_color = true,
        multilines = {
            enabled = true,
        },
        add_messages = {
            messages = true,
            display_count = true
        },
        show_related = {
            enabled = true,
        }
    },
})
