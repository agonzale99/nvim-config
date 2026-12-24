return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        local ts = require("nvim-treesitter")

        -- Install language parsers
        ts.install({
            "c",
            "cpp",
            "lua",
            "python",
            "bash",
            "fish",
            "make",
            "cmake",
            "json",
            "markdown",
            "markdown_inline",
            "query",
        })

        -- Automatically enable Treesitter highlighting
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup(
                "Treesitter", { clear = true }
            ),

            pattern = {
                "c",
                "cpp",
                "lua",
                "python",
                "sh",
                "fish",
                "make",
                "cmake",
                "json",
                "markdown",
                "query",
            },

            callback = function()
                vim.treesitter.start()

                vim.wo.foldmethod = "expr"
                vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo.foldlevel = 99
            end,
        })
    end,
}
