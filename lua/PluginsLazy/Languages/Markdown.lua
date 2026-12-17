---@type LazySpec
return {
    {
        "https://github.com/MeanderingProgrammer/render-markdown.nvim.git",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {
            file_types = {
                "markdown",
                "Avante",
            },
            completions = {
                lsp = {
                    enabled = true,
                },
            },
            latex = {
                enabled = false,
            },
            code = {
                left_pad = 1,
                border = "thin",
                position = "right",
            },
            pipe_table = {
                border = {
                    "╭",
                    "┬",
                    "╮",
                    "├",
                    "┼",
                    "┤",
                    "╰",
                    "┴",
                    "╯",
                    "│",
                    "─",
                },
            },
            anti_conceal = {
                enabled = false,
            },
            lsp = {
                enabled = true,
            },
        },
        ft = { "markdown", "Avante" },
    },
    {
        "https://github.com/techwizrd/render-latex.nvim.git",
        opts = {},
        enabled = os.getenv("TERM") == "xterm-kitty",
    },
    {
        "https://github.com/rshkarin/mason-nvim-lint.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, "markdownlint-cli2")
        end,
    },
    {
        "https://codeberg.org/mfussenegger/nvim-lint.git",
        optional = true,
        opts = {
            ["markdown"] = { "markdownlint-cli2" },
        },
    },
    {
        "https://github.com/rshkarin/mason-nvim-lint.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_install = opts.ensure_install or {}
            table.insert(opts.ensure_install, "markdownlint-cli2")
        end,
    },
    {
        "https://github.com/lewis6991/ts-install.nvim.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_install = opts.ensure_install or {}
            table.insert(opts.ensure_install, "markdown")
        end,
    },
}
