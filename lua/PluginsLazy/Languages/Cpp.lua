---@type LazySpec
return {
    {
        "https://codeberg.org/mfussenegger/nvim-lint.git",
        optional = true,
        opts = function(_, opts)
            opts["cmake"] = opts["cmake"] or {}
            opts["c"] = opts["c"] or {}
            opts["cpp"] = opts["cpp"] or {}
            opts["objc"] = opts["objc"] or {}
            -- table.insert(opts["cmake"], "cmakelint")
            -- table.insert(opts["c"], "clang-tidy")
            -- table.insert(opts["cpp"], "clang-tidy")
            -- table.insert(opts["objc"], "clang-tidy")
            require("lint").linters["clang-tidy"] = require("lint").linters["clangtidy"]
            require("lint").linters["clang-tidy"].args = {
                "--quiet",
                "--enable-module-headers-parsing",
                "-p",
                "build",
            }
        end,
    },
    {
        "https://github.com/lewis6991/ts-install.nvim.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_install = opts.ensure_install or {}
            table.insert(opts.ensure_install, "c")
            table.insert(opts.ensure_install, "cpp")
            table.insert(opts.ensure_install, "lua")
            table.insert(opts.ensure_install, "cmake")
        end,
    },
    {
        "https://github.com/mason-org/mason-lspconfig.nvim.git",
        optional = true,
        ---@param opts MasonLspconfigSettings
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            -- table.insert(opts.ensure_installed, "clice")
            vim.lsp.enable({
                -- "clangd",
                "clice",
                -- "ccls",
            })
            vim.lsp.config("clangd", {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=never",
                    "--completion-parse=auto",
                    "--completion-style=bundled",
                    "--function-arg-placeholders",
                    "--fallback-style=microsoft",
                    "--pch-storage=memory",
                    "--function-arg-placeholders=true",
                    "--header-insertion=never",
                    "--experimental-modules-support",
                },
                init_options = {
                    usePlaceholders = true,
                    clangdFileStatus = true,
                    completeUnimported = true,
                },
            })
            vim.lsp.config("ccls", {
                init_options = {
                    cache = {
                        directory = ".cache/ccls",
                    },
                    index = {
                        threads = 32,
                        comments = 2,
                    },
                    client = {
                        snippetSupport = true,
                    },
                    compilationDatabaseDirectory = "build",
                    completion = {
                        placeholder = true,
                    },
                },
            })
            -- vim.lsp.config("clice", {
            -- })
        end,
    },
    {
        "https://github.com/nvim-neotest/neotest.git",
        dependencies = {
            {
                "https://github.com/orjangj/neotest-ctest.git",
                dependencies = {
                    "https://codeberg.org/mfussenegger/nvim-dap.git",
                },
            },
            "https://github.com/nvim-lua/plenary.nvim.git",
        },
        opts = function(_, opts)
            local neotest_ns = vim.api.nvim_create_namespace("neotest")
            vim.diagnostic.config({
                virtual_text = {
                    format = function(diagnostic)
                        -- Convert newlines, tabs and whitespaces into a single whitespace
                        -- for improved virtual text readability
                        local message = diagnostic.message:gsub("[\r\n\t%s]+", " ")
                        return message
                    end,
                },
            }, neotest_ns)
            opts.adapters = opts.adapters or {}
            table.insert(opts.adapters, require("neotest-ctest"))
        end,
    },
    {
        "https://github.com/rshkarin/mason-nvim-lint.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, "cmakelint")
            table.insert(opts.ensure_installed, "clang-tidy")
        end,
    },
    {
        "https://github.com/danymat/neogen.git",
        opts = {},
    },
    {
        "https://github.com/jay-babu/mason-nvim-dap.nvim.git",
        optional = true,
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, "codelldb")
        end,
    },
    {
        "https://github.com/Mythos-404/xmake.nvim.git",
        opts = {
            on_save = {
                reload_project_info = false,
                lsp_compile_commands = {
                    enable = false,
                    output_dir = "build",
                },
            },
        },
    },
    {
        "https://github.com/ranjithshegde/ccls.nvim.git",
        opts = {
            lsp = {},
        },
    },
    {
        "https://github.com/Civitasv/cmake-tools.nvim.git",
        enabled = true,
        dependencies = {
            "https://github.com/stevearc/overseer.nvim.git",
            "https://github.com/nvim-lua/plenary.nvim.git",
            "https://codeberg.org/mfussenegger/nvim-dap.git",
        },
        opts = {
            cmake_regenerate_on_save = false,
            -- cmake_command = "cmake",
            cmake_build_directory = function()
                return "build/${variant:buildType}"
            end,
            cmake_compile_commands_options = {
                action = "none",
            },
            cmake_executor = {
                name = "terminal",
                -- name = "overseer",
                opts = {},
            },
            cmake_runner = {
                name = "overseer",
                opts = {},
            },
            cmake_notifications = {
                runner = { enabled = true },
                executor = { enabled = true },
                spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }, -- icons used for progress display
                refresh_rate_ms = 100, -- how often to iterate icons
            },
            cmake_dap_configuration = { -- debug settings for cmake
                name = "CMakeDebugC",
                type = "gdb",
                request = "launch",
                stopOnEntry = false,
                console = "integratedTerminal",
            },
        },
        config = function(_, opts)
            require("cmake-tools").setup(opts)
        end,
    },
    {},
    {
        "https://github.com/Blackcyan30/nvim-doccomment-tags.git",
        lazy = true,
        ft = { "c", "cpp" },
        config = function(_, opts)
            require("nvim-doccomment-tags.doccomment-tags").setup(opts)
        end,
        opts = {
            tags = {
                "@a",
                "@addindex",
                "@addtogroup",
                "@anchor",
                "@arg",
                "@attention",
                "@author",
                "@authors",
                "@b",
                "@brief",
                "@bug",
                "@c",
                "@callergraph",
                "@callgraph",
                "@category",
                "@cite",
                "@class",
                "@code",
                "@collaborationgraph",
                "@concept",
                "@cond",
                "@copybrief",
                "@copydetails",
                "@copydoc",
                "@copyright",
                "@date",
                "@def",
                "@defgroup",
                "@deprecated",
                "@details",
                "@diafile",
                "@dir",
                "@directorygraph",
                "@docbookinclude",
                "@docbookonly",
                "@dontinclude",
                "@dot",
                "@dotfile",
                "@doxyconfig",
                "@e",
                "@else",
                "@elseif",
                "@em",
                "@emoji",
                "@endcode",
                "@endcond",
                "@enddocbookonly",
                "@enddot",
                "@endhtmlonly",
                "@endif",
                "@endinternal",
                "@endlatexonly",
                "@endlink",
                "@endmanonly",
                "@endmermaid",
                "@endmsc",
                "@endparblock",
                "@endrtfonly",
                "@endsecreflist",
                "@enduml",
                "@endverbatim",
                "@endxmlonly",
                "@enum",
                "@example",
                "@exception",
                "@extends",
                "@f",
                "@file",
                "@fileinfo",
                "@fn",
                "@groupgraph",
                "@headerfile",
                "@hidecallergraph",
                "@hidecallgraph",
                "@hidecollaborationgraph",
                "@hidedirectorygraph",
                "@hideenumvalues",
                "@hidegroupgraph",
                "@hideincludedbygraph",
                "@hideincludegraph",
                "@hideinheritancegraph",
                "@hideinitializer",
                "@hideinlinesource",
                "@hiderefby",
                "@hiderefs",
                "@htmlinclude",
                "@htmlonly",
                "@idlexcept",
                "@if",
                "@ifnot",
                "@image",
                "@implements",
                "@important",
                "@include",
                "@includedbygraph",
                "@includedoc",
                "@includegraph",
                "@includelineno",
                "@ingroup",
                "@inheritancegraph",
                "@interface",
                "@internal",
                "@invariant",
                "@latexinclude",
                "@latexonly",
                "@li",
                "@line",
                "@lineinfo",
                "@link",
                "@mainpage",
                "@maninclude",
                "@manonly",
                "@memberof",
                "@mermaid",
                "@mermaidfile",
                "@module",
                "@msc",
                "@mscfile",
                "@n",
                "@name",
                "@namespace",
                "@noop",
                "@nosubgrouping",
                "@note",
                "@overload",
                "@p",
                "@package",
                "@page",
                "@par",
                "@paragraph",
                "@param",
                "@parblock",
                "@plantumlfile",
                "@post",
                "@pre",
                "@private",
                "@privatesection",
                "@property",
                "@protected",
                "@protectedsection",
                "@protocol",
                "@public",
                "@publicsection",
                "@pure",
                "@qualifier",
                "@raisewarning",
                "@ref",
                "@refitem",
                "@related",
                "@relatedalso",
                "@relates",
                "@relatesalso",
                "@remark",
                "@remarks",
                "@requirement",
                "@result",
                "@return",
                "@returns",
                "@retval",
                "@rtfinclude",
                "@rtfonly",
                "@sa",
                "@satisfies",
                "@secreflist",
                "@section",
                "@see",
                "@short",
                "@showdate",
                "@showenumvalues",
                "@showinitializer",
                "@showinlinesource",
                "@showrefby",
                "@showrefs",
                "@since",
                "@skip",
                "@skipline",
                "@snippet",
                "@snippetdoc",
                "@snippetlineno",
                "@startuml",
                "@static",
                "@struct",
                "@subpage",
                "@subparagraph",
                "@subsection",
                "@subsubparagraph",
                "@subsubsection",
                "@tableofcontents",
                "@test",
                "@throw",
                "@throws",
                "@todo",
                "@tparam",
                "@typedef",
                "@union",
                "@until",
                "@var",
                "@verbatim",
                "@verbinclude",
                "@verifies",
                "@version",
                "@vhdlflow",
                "@warning",
                "@weakgroup",
                "@xmlinclude",
                "@xmlonly",
                "@xrefitem",
            },
        },
    },
}
