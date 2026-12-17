require("LuaLibrary").Layout.Setup()
require("PluginManager").Setup()
require("Config.Configura")
vim.pack.add({
    "https://github.com/folke/lazy.nvim.git",
})

require("lazy").setup({
    spec = {
        { import = "PluginsLazy.Editor" },
        { import = "PluginsLazy.PackageManager" },
        { import = "PluginsLazy.Treesitter" },
        { import = "PluginsLazy.Themes" },
        { import = "PluginsLazy.VSC" },
        { import = "PluginsLazy.Code.Formatter" },
        { import = "PluginsLazy.Code.Task" },
        { import = "PluginsLazy.Languages.Cpp" },
        { import = "PluginsLazy.Languages.Markdown" },
        -- { import = "PluginsLazy.Languages.CSharp" },
        { import = "PluginsLazy.LanguageServerProtocol.Lsp" },
        { import = "PluginsLazy.LanguageServerProtocol.NVimCmp" },
        -- { import = "PluginsLazy.LanguageServerProtocol.BlinkCmp" },
    },
}, {})
require("Config.AutoCommands")
require("Config.Keymaps.EmacsKeymap")
require("Config.Keymaps.PluginKeymap")
require("LSPConfigs")
vim.cmd.colorscheme("catppuccin-latte")
