local group = vim.api.nvim_create_augroup("Core", {
    clear = true,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    desc = "Highlight copied text",
    callback = function()
        vim.hl.on_yank({
            higroup = "IncSearch",
            timeout = 1000,
        })
    end,
})
