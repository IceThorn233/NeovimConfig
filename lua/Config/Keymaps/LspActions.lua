local API = {}

if pcall(require, "telescope") then
    local t = require("telescope.builtin")
    API.LspDefinitions = t.lsp_definitions
    API.LspReferences = t.lsp_references
elseif pcall(require, "fzf-lua") then
    local FzfLua = require("fzf-lua")
    API.LspReferences = FzfLua.lsp_references
    API.LspDefinitions = FzfLua.lsp_definitions
else
    API.LspReferences = vim.lsp.buf.references
    API.LspDefinitions = vim.lsp.buf.definition
end

API.LspDeclaration = vim.lsp.buf.declaration
if pcall(require, "inc_rename") then
    API.LspRename = function()
        return ":IncRename " .. vim.fn.expand("<cword>")
    end
else
    API.LspRename = vim.lsp.buf.rename
end

if pcall(require, "live-rename") then
    API.LspRename = require("live-rename").rename
end
return API
