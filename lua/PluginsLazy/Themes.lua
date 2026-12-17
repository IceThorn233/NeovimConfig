return {
    "https://github.com/catppuccin/nvim.git",
    name = "catppuccin",
    ---@type CatppuccinOptions
    opts = {
        flavour = "latte",
        background = {
            light = "latte",
            dark = "macchiato",
        },
        term_colors = true,
        lsp_styles = { -- Handles the style of specific lsp hl groups (see `:h lsp-highlight`).
            virtual_text = {
                errors = { "italic" },
                hints = { "italic" },
                warnings = { "italic" },
                information = { "italic" },
                ok = { "italic" },
            },
            underlines = {
                errors = { "underline" },
                hints = { "underline" },
                warnings = { "underline" },
                information = { "underline" },
                ok = { "underline" },
            },
            inlay_hints = {
                background = true,
            },
        },
        custom_highlights = function(colors)
            return {
                ["CmpItemMenu"] = { fg = colors.sky },
                ["HoverBorder"] = { fg = colors.blue },
                ["CokelineBufferVisible"] = { fg = colors.surface1, bg = colors.mantle },
                ["CokelineBufferSelected"] = { fg = colors.text, bg = colors.base },
                ["CokelineCloseButton"] = { fg = colors.surface1, bg = colors.mantle },
                ["CokelineCloseButtonVisible"] = { fg = colors.surface1, bg = colors.mantle },
                ["CokelineCloseButtonSelected"] = { fg = colors.red, bg = colors.base },
                ["CokelineTab"] = { fg = colors.surface1, bg = colors.mantle },
                ["CokelineTabSelected"] = { fg = colors.sky, bg = colors.base },
                ["CokelineTabSeparator"] = { fg = colors.surface1, bg = colors.mantle },
                ["CokelineTabSeparatorSelected"] = { fg = colors.surface1, bg = colors.base },
                ["CokelineNumbers"] = { fg = colors.subtext0, bg = colors.mantle },
                ["CokelineNumbersVisible"] = { fg = colors.subtext0, bg = colors.mantle },
                ["CokelineNumbersSelected"] = { fg = colors.subtext0, bg = colors.base },
                ["CokelineIndicatorVisible"] = { fg = colors.peach, bg = colors.mantle },
                ["CokelineIndicatorSelected"] = { fg = colors.peach, bg = colors.base },
            }
        end,
        integrations = {
            cmp = true,
            alpha = true,
            blink_cmp = {
                style = "bordered",
            },
            colorful_winsep = {
                enabled = true,
            },
            blink_indent = true,
            diffview = true,
            dropbar = {
                enabled = true,
                color_mode = true,
            },
            fzf = true,
            gitsigns = true,
            grug_far = true,
            neotree = true,
            leap = true,
            neotest = true,
            neogit = true,
            dap = true,
            mason = true,
            telescope = {
                enabled = true,
            },
            lsp_trouble = true,
            which_key = true,
            illuminate = true,
        },
    },
}
