vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("GitCommit", {
        clear = true,
    }),
    pattern = {
        "gitcommit",
    },
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = "en_us"
    end,
})
vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("OverwriteFiletype", {
        clear = true,
    }),
    callback = function(eventOptions)
        local owfts = {
            [ [[.*/.*%.props$]] ] = "msbuild",
            [ [[.*/.*%.tasks$]] ] = "msbuild",
            [ [[.*/.*%.targets$]] ] = "msbuild",
            [ [[.*/.*%.csproj$]] ] = "msbuild",
            [ [[.*/.*%.vbproj$]] ] = "msbuild",
            [ [[.*/.*%.fsproj$]] ] = "msbuild",
        }
        local bufid = eventOptions.buf
        local realpath = vim.api.nvim_buf_get_name(bufid)
        for pattern, filetype in pairs(owfts) do
            if realpath:match(pattern) ~= nil then
                vim.bo[bufid].filetype = filetype
            end
        end
    end,
})
vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("SetClipboardAndAutoSave", { clear = true }),
    callback = function()
        local Index = 0
        while Index < vim.fn.argc() do
            local Argument = vim.fn.argv(Index)
            if type(Argument) == "string" and vim.fn.exists(Argument) then
                local realpath = vim.uv.fs_realpath(Argument)
                if realpath ~= nil then
                    print(realpath)
                    if vim.fn.isdirectory(realpath) == 1 then
                        vim.uv.chdir(Argument)
                    elseif realpath:match([[^.*%.StScreen$]]) ~= nil then
                        print(realpath)
                        vim.o.clipboard = "unnamedplus"
                    end
                end
            end
            Index = Index + 1
        end
        local realpath, _, _ = vim.uv.fs_realpath(vim.fn.getcwd())
        if realpath ~= nil and realpath:match([[^.*/nvim$]]) ~= nil then
            if pcall(require, "autosave") then
                require("autosave").disable()
            end
        end
    end,
})
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("ConfiguraOnLspAttach", { clear = true }),
    callback = function(eventArgs)
        local lspClient = vim.lsp.get_client_by_id(eventArgs.data.client_id)
        if lspClient and lspClient:supports_method("textDocument/foldingRange") then
            vim.wo[vim.api.nvim_get_current_win()][0].foldexpr = [[v:lua.vim.lsp.foldexpr()]]
        end
        if lspClient and lspClient:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true)
        end
    end,
})
