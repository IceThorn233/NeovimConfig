local function CheckIfTheModuleExists(ModuleName)
    return pcall(require, ModuleName)
end

vim.diagnostic.config({
    virtual_text = true,
    update_in_insert = true,
    underline = true,
})

vim.lsp.enable({
    "bashls",
    "zls",
    "rust-analyzer",
    -- "ccls",
    "tablo",
    -- "lua_ls",
    "emmylua_ls",
    "jsonls",
    "lemminx",
    "neocmake",
    "yamlls",
    "msbuild_project_tools_server",
})
vim.lsp.config("bashls", {
    filetypes = {
        "zsh",
        "sh",
        "bash",
        "csh",
        "ksh",
    },
})
vim.api.nvim_set_hl(0, "@lsp.mod.inactive", { link = "Comment", default = true })
vim.lsp.config("emmylua_ls", {
    on_init = function(client)
        -- If the workspace has its own emmylua_ls/lua_ls config file, defer to it.
        if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if
                path ~= vim.fn.stdpath("config")
                and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
            then
                return
            end
            if (vim.uv.fs_realpath(path) or ""):match([[^.*nvim.?$]]) then
                client.config.settings.emmylua = {
                    runtime = {
                        version = "LuaJIT",
                        requirePattern = {
                            "lua/?.lua",
                            "lua/?/init.lua",
                        },
                    },
                    diagnostics = {
                        globals = { "vim" },
                    },
                    -- Make the server aware of Neovim runtime files
                    workspace = {
                        checkThirdParty = false,
                        library = vim.api.nvim_get_runtime_file("", true),
                    },
                }
            end
        end
    end,
    settings = {
        emmylua = {
            completion = {
                autoRequire = false,
            },
        },
    },
})
vim.lsp.config("lua_ls", {
    on_init = function(client)
        if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if
                path ~= vim.fn.stdpath("config")
                and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
            then
                return
            end
            if (vim.uv.fs_realpath(path) or ""):match([[^.*nvim.?$]]) then
                client.config.settings.Lua = {
                    runtime = {
                        version = "LuaJIT",
                        path = {
                            "lua/?.lua",
                            "lua/?/init.lua",
                        },
                    },
                    -- Make the server aware of Neovim runtime files
                    workspace = {
                        checkThirdParty = false,
                        library = vim.api.nvim_get_runtime_file("", true),
                    },
                }
            end
        end
    end,
    settings = {
        Lua = {
            completion = {
                autoRequire = false,
            },
        },
        tsserver = {},
    },
})

local HasOmniSharpExtended = CheckIfTheModuleExists("omnisharp_extended")
vim.lsp.config("lua_ls", {})
if HasOmniSharpExtended then
    vim.lsp.enable("omnisharp")
    vim.lsp.config("omnisharp", {
        ---@type lspconfig.settings.omnisharp
        settings = {
            razor = {
                enable = true,
                format = {
                    enable = true,
                },
                completion = {
                    commitElementsWithSpace = true,
                },
            },
            omnisharp = {
                enableMsBuildLoadProjectsOnDemand = true,
                loggingLevel = "information",
            },
            csharp = {
                referencesCodeLens = {},
                format = {
                    enable = true,
                },
            },
            dotnet = {
                enableXamlTools = true,
                completion = {
                    provideRegexCompletions = true,
                },
                formatting = {},
                codeLens = {
                    enableReferencesCodeLens = true,
                    enableTestsCodeLens = false,
                },
            },
            RenameOptions = {
                RenameInComments = true,
                RenameOverloads = true,
                RenameInStrings = nil,
            },
        },
        handlers = {
            ["textDocument/definition"] = require("omnisharp_extended").definition_handler,
            ["textDocument/typeDefinition"] = require("omnisharp_extended").type_definition_handler,
            ["textDocument/references"] = require("omnisharp_extended").references_handler,
            ["textDocument/implementation"] = require("omnisharp_extended").implementation_handler,
        },
    })
end
vim.lsp.config("lemminx", {
    settings = {
        xml = {
            format = {
                formatComments = false,
                splitAttributes = true,
            },
            completion = {
                autoCloseTags = true,
            },
            validation = {
                enable = false,
            },
            fileAssociations = {
                {
                    pattern = "**/*.slnx",
                    systemId = "https://fastly.jsdelivr.net/gh/microsoft/vs-solutionpersistence@main/src/Microsoft.VisualStudio.SolutionPersistence/Serializer/Xml/Slnx.xsd",
                },
            },
        },
    },
})
vim.lsp.config("rust_analyzer", {
    ["rust-analyzer"] = {
        lens = {
            debug = {
                enable = true,
            },
            enable = true,
            implementations = {
                enable = true,
            },
            references = {
                adt = {
                    enable = true,
                },
                enumVariant = {
                    enable = true,
                },
                method = {
                    enable = true,
                },
                trait = {
                    enable = true,
                },
            },
            run = {
                enable = true,
            },
            updateTest = {
                enable = true,
            },
        },
    },
})
vim.lsp.config("yamlls", {
    settings = {
        yaml = {
            schemas = {
                ["https://www.schemastore.org/clang-format-21.x.json"] = ".clang-format",
                ["https://www.schemastore.org/clang-tidy.json"] = ".clang-tidy",
                ["https://cmakefmt.dev/schemas/latest/schema.json"] = ".cmakefmt.yaml",
            },
        },
    },
})
vim.lsp.config("jsonls", {
    settings = {
        json = {
            schemas = {
                {
                    fileMatch = {
                        ".luarc.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/LuaLS/vscode-lua@master/setting/schema.json",
                },
                {
                    fileMatch = {
                        "tasks.json",
                    },
                    url = vim.fn.stdpath("config") .. "/Schema/JSON/VisualStudioCode.Tasks.Schema.json",
                },
                {
                    fileMatch = {
                        "launch.json",
                    },
                    url = "https://codeberg.org/mfussenegger/dapconfig-schema/raw/branch/master/dapconfig-schema.json",
                },
                {
                    fileMatch = {
                        "CMakePresets.json",
                        "CMakeUserPresets.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/Kitware/CMake@master/Help/manual/presets/schema.json",
                },
                {
                    fileMatch = {
                        "vcpkg-tools.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/microsoft/vcpkg-tool@main/docs/vcpkg-tools.schema.json",
                },
                {
                    fileMatch = {
                        "vcpkg-configuration.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/microsoft/vcpkg-tool@main/docs/vcpkg-configuration.schema.json",
                },
                {
                    fileMatch = {
                        "vcpkg.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/microsoft/vcpkg-tool@main/docs/vcpkg.schema.json",
                },
                {
                    fileMatch = {
                        "package.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/SchemaStore/schemastore@master/src/schemas/json/package.json",
                },
                {
                    fileMatch = {
                        ".emmyrc.json",
                    },
                    url = "https://fastly.jsdelivr.net/gh/EmmyLuaLs/emmylua-analyzer-rust@main/crates/emmylua_code_analysis/resources/schema.json",
                },
            },
        },
    },
})
vim.lsp.config("msbuild_project_tools_server", {
    cmd = { "MSBuildProjectTools.LanguageServer.Host" },
})
vim.lsp.log.set_level(vim.log.levels.OFF)
