---@type LazySpec
return {
    {
        "https://github.com/mason-org/mason-lspconfig.nvim.git",
        optional = true,
        opts = function(_, Options)
            Options.ensure_installed = Options.ensure_installed or {}
            table.insert(Options.ensure_installed, "omnisharp")
        end,
    },
    {
        "https://github.com/romus204/tree-sitter-manager.nvim.git",
        optional = true,
        opts = function(_, Options)
            Options.ensure_installed = Options.ensure_installed or {}
            table.insert(Options.ensure_installed, "c_sharp")
            table.insert(Options.ensure_installed, "fsharp")
        end,
    },
    {
        "https://github.com/Hoffs/omnisharp-extended-lsp.nvim.git",
    },
    {
        "https://github.com/nvim-neo-tree/neo-tree.nvim.git",
        optional = true,
        dependencies = {
            "https://github.com/alessandropietrobelli/dotnet-tree.nvim.git",
        },
        opts = function(_, opts)
            opts.sources = opts.sources or {}
            table.insert(opts.sources, "dotnet-tree")
            table.insert(opts.source_selector.sources, { source = "dotnet-tree", display_name = " 󰘐 .NET" })
        end,
    },
    {
        "https://github.com/lewis6991/ts-install.nvim.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_install = opts.ensure_install or {}
            opts["dotnet-tree"] = {
                window = {
                    position = "right",
                },
            }
            table.insert(opts.ensure_install, "fsharp")
            table.insert(opts.ensure_install, "c_sharp")
        end,
    },
    {
        "https://github.com/nvim-neotest/neotest.git",
        dependencies = {
            "https://github.com/Issafalcon/neotest-dotnet.git",
        },
        optional = true,
        ---@type neotest.Config | fun(_,neotest.Config)
        ---@param NeotestOption neotest.Config
        opts = function(_, NeotestOption)
            NeotestOption = NeotestOption or {}
            NeotestOption.adapters = NeotestOption.adapters or {}
            table.insert(
                NeotestOption.adapters,
                require("neotest-dotnet")({
                    dap = {
                        adapter_name = "netcoredbg",
                    },
                })
            )
        end,
    },
    {
        "https://github.com/alessandropietrobelli/nuget.nvim.git",
        opts = {},
    },
    {
        "https://github.com/alessandropietrobelli/dotnet-tree.nvim.git",
        build = [=[dotnet tool install -g dotnet-counters]=],
        opts = {},
    },
}
