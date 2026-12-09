---@type LazySpec
return {
    {
        "https://github.com/lewis6991/gitsigns.nvim.git",
        opts = {},
        config = function(_, opts)
            require("gitsigns").setup(opts)
        end,
    },
    {
        "https://github.com/hrsh7th/nvim-cmp.git",
        optional = true,
        dependencies = {
            "https://github.com/petertriho/cmp-git.git",
        },
        opts = function(_, opts)
            table.insert(require("cmp").get_config().sources, { name = "git" })
        end,
    },
    {
        "NeogitOrg/neogit",
        lazy = false,
        dependencies = {
            "sindrets/diffview.nvim", -- optional
            "m00qek/baleia.nvim", -- optional
            "nvim-telescope/telescope.nvim", -- optional
        },
        opts = {},
    },
}
