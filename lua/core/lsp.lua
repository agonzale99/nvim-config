-- Autosave after semantic rename
local method = "textDocument/rename"
local original_handler = vim.lsp.handlers[method]

vim.lsp.handlers[method] = function(err, result, ctx, config)
    original_handler(err, result, ctx, config)

    if not err and result then
        vim.cmd("wall")
    end
end

-- LSP Key maps
local group = vim.api.nvim_create_augroup("LspKeymaps", {
    clear = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = group,

    callback = function(event)
        local function map(keys, action, description)
            vim.keymap.set("n", keys, action, {
                buffer = event.buf,
                desc = description,
            })
        end

        -- Navigation
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gD", vim.lsp.buf.declaration, "Go to declaration")

        -- Code actions
        map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
        map("<leader>cf", function()
        vim.lsp.buf.format({
            bufnr = event.buf,
            async = false,
        })
        end, "Format code")

        -- Diagnostics
        map("<leader>ld", vim.diagnostic.open_float, "Show diagnostic")

        -- Documentation
        map("<leader>ls", vim.lsp.buf.signature_help, "Signature help")
    end,
})

-- Diagnostic configuration
vim.diagnostic.config({
    virtual_text = {
        spacing = 4,
        prefix = "●",

        severity = {
            min = vim.diagnostic.severity.WARN,
        },
    },

    virtual_lines = false,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,

    float = {
        border = "rounded",
        source = "if_many",
    },
})
