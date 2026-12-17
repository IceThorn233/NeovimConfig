---@type LazySpec
return {
    {
        "https://github.com/nvim-treesitter/nvim-treesitter.git",
        opts = {},
    },
    {
        "https://github.com/JoosepAlviste/nvim-ts-context-commentstring.git",
        ---@type ts_context_commentstring.Config
        opts = {
            enable_autocmd = false,
            languages = {},
        },
        config = function(_, opts)
            require("ts_context_commentstring").setup(opts)
            vim.filetype.get_option = function(filetype, option)
                return option == "commentstring"
                        and require("ts_context_commentstring.internal").calculate_commentstring()
                    or vim.filetype.get_option(filetype, option)
            end
        end,
    },
    {
        "https://github.com/lewis6991/ts-install.nvim.git",
        dependencies = {
            "https://github.com/nvim-treesitter/nvim-treesitter.git",
        },
        opts = {
            ensure_install = {
                "lua",
                "json",
                "xml",
                "yaml",
                "bash",
                "toml",
                "zsh",
            },
        },
    },
    {
        "https://github.com/HiPhish/rainbow-delimiters.nvim.git",
        ---@type rainbow_delimiters.config
        opts = {
            strategy = {},
            query = {},
            highlight = {},
        },
        config = function(_, options)
            require("rainbow-delimiters.setup").setup(options)
        end,
    },
    {
        "https://github.com/folke/ts-comments.nvim.git",
        enabled = false,
        opts = {},
    },
    {
        "https://github.com/windwp/nvim-ts-autotag.git",
        opts = {},
    },
}
