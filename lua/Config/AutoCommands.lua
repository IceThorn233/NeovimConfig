vim.api.nvim_create_augroup("GitCommit", {
    clear = true,
})
vim.api.nvim_create_autocmd("BufEnter", {
    group = "GitCommit",
    pattern = {
        "gitcommit",
    },
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = "en_us"
    end,
})
vim.api.nvim_create_autocmd("VimEnter", {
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
            if pcall(require, "autosave") ~= nil then
                require("autosave").disable()
            end
        end
    end,
})
