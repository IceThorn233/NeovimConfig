local KeymappingFallback = function(Fallback)
    Fallback()
end
---@type LazySpec
return {
    {
        "https://github.com/hrsh7th/nvim-cmp.git",
        dependencies = {
            {
                "https://github.com/saadparwaiz1/cmp_luasnip.git",
                dependencies = {
                    "https://github.com/L3MON4D3/LuaSnip.git",
                },
            },
            "https://github.com/onsails/lspkind.nvim.git",
            "https://github.com/hrsh7th/cmp-nvim-lsp.git",
            "https://github.com/hrsh7th/cmp-nvim-lsp-signature-help.git",
            "https://github.com/bydlw98/cmp-env.git",
            "https://github.com/hrsh7th/cmp-path.git",
            "https://github.com/hrsh7th/cmp-buffer.git",
        },
        opts = function(_, opts)
            local tabKeymap = function(Fallback)
                local Cmp = require("cmp")
                local Luasnip = require("luasnip")
                if Cmp.visible() then
                    Cmp.confirm({
                        select = true,
                    })
                elseif Luasnip.locally_jumpable(1) then
                    Luasnip.jump(1)
                else
                    Fallback()
                end
            end
            local sTabKeymap = function()
                if require("luasnip").locally_jumpable(-1) then
                    require("luasnip").jump(-1)
                end
            end
            ---@type cmp.ConfigSchema
            local localOpts = {
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = {
                        scrolloff = 5,
                        side_padding = 0,
                        max_height = 20,
                        scrollbar = true,
                    },
                    documentation = {
                        scrolloff = 5,
                        side_padding = 0,
                        max_height = 30,
                        max_width = 60,
                        scrollbar = true,
                    },
                },
                mapping = {
                    ["<A-p>"] = require("cmp").mapping.scroll_docs(-4),
                    ["<A-n>"] = require("cmp").mapping.scroll_docs(4),
                    ["<DOWN>"] = require("cmp").mapping.select_next_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                    ["<UP>"] = require("cmp").mapping.select_prev_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                    ["<A-j>"] = require("cmp").mapping.select_next_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                    ["<A-k>"] = require("cmp").mapping.select_prev_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                    ["<A-SPACE>"] = require("cmp").mapping.complete(),
                    ["<A-g>"] = require("cmp").mapping.complete(),
                    ["<C-SPACE>"] = require("cmp").mapping.close(),
                    ["<TAB>"] = {
                        ["i"] = tabKeymap,
                        ["s"] = tabKeymap,
                    },
                    ["<S-TAB>"] = {
                        ["i"] = sTabKeymap,
                        ["s"] = sTabKeymap,
                    },
                    ["<C-n>"] = KeymappingFallback,
                    ["<C-p>"] = KeymappingFallback,
                    ["<C-y>"] = KeymappingFallback,
                    ["<C-e>"] = KeymappingFallback,
                },
                sources = require("cmp").config.sources({
                    { name = "nvim_lsp" },
                    { name = "nvim_lsp_signature_help" },
                    { name = "luasnip" },
                    { name = "path" },
                    { name = "env" },
                    { name = "buffer" },
                }, { name = "buffer" }),
                formatting = {
                    fields = { "abbr", "icon", "kind", "menu" },
                    format = function(entry, vimItem)
                        ---@type vim.CompletedItem
                        vimItem = require("lspkind").cmp_format({
                            maxwidth = {
                                menu = 20, -- leading text (labelDetails)
                                abbr = 96, -- actual suggestion item
                            },
                            menu = {
                                ["buffer"] = "BUF",
                                ["nvim_lsp"] = "LSP",
                                ["nvim_lsp_signature_help"] = "SIGN",
                                ["nvim_lua"] = "LUA",
                                ["path"] = "PATH",
                                ["luasnip"] = "SNIP",
                                ["env"] = "ENV",
                                ["git"] = "GIT",
                                ["cmdline"] = "CMD",
                                ["dap"] = "REPL",
                            },
                        })(entry, vimItem)
                        vimItem.menu_hl_group = "CmpItemMenu"
                        vimItem.icon = vimItem.icon and ("[" .. vimItem.icon .. " ]") or "   "
                        vimItem.kind = vimItem.kind and ("[" .. vimItem.kind .. "]") or ""
                        vimItem.menu = ("[%-4s]"):format(vimItem.menu or entry.source.name:upper())
                        return vimItem
                    end,
                },
            }
            return require("LuaLibrary").Table.TableDeepExtend("Force", opts, localOpts)
        end,
        config = function(_, opts)
            require("cmp").setup(opts)
            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })
        end,
    },
    {
        "https://github.com/hrsh7th/cmp-cmdline.git",
        dependencies = {
            "https://github.com/hrsh7th/nvim-cmp.git",
        },
        opts = function(_, opts)
            local cmdlineModeKeymap = {
                ["<DOWN>"] = {
                    ["c"] = require("cmp").mapping.select_next_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                },
                ["<UP>"] = {
                    ["c"] = require("cmp").mapping.select_prev_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                },
                ["<A-j>"] = {
                    ["c"] = require("cmp").mapping.select_next_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                },
                ["<A-k>"] = {
                    ["c"] = require("cmp").mapping.select_prev_item({
                        behavior = require("cmp").SelectBehavior.Insert,
                    }),
                },
                ["<A-SPACE>"] = {
                    ["c"] = require("cmp").mapping.complete(),
                },
                ["<A-g>"] = {
                    ["c"] = require("cmp").mapping.complete(),
                },
                ["<C-SPACE>"] = {
                    ["c"] = require("cmp").mapping.close(),
                },
                ["<TAB>"] = {
                    ["c"] = require("cmp").mapping.confirm({
                        select = true,
                    }),
                },
            }
            local localOpts = {
                [":"] = {
                    mapping = cmdlineModeKeymap,
                    sources = require("cmp").config.sources({
                        { name = "path" },
                        { name = "cmdline" },
                    }, {}),
                },
                [{ "/", "?" }] = {
                    mapping = cmdlineModeKeymap,
                    sources = {
                        { name = "buffer" },
                    },
                },
            }
            return require("LuaLibrary").Table.TableDeepExtend("Force", opts, localOpts)
        end,
        config = function(_, opts)
            for mode, opt in pairs(opts) do
                require("cmp").setup.cmdline(mode, opt)
            end
        end,
    },
    {
        "https://github.com/onsails/lspkind.nvim.git",
        ---@type LspkindOpts
        opts = {
            mode = "text_symbol",
            preset = "codicons",
        },
        config = function(_, opts)
            require("lspkind").init(opts)
        end,
    },
}
