return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    lazy = false,

    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },

    config = function()
        require("nvim-treesitter-textobjects").setup({
            select = {
                lookahead = true,
                selection_modes = {
                    ["@function.outer"] = "V",
                    ["@function.inner"] = "v",
                },
            },
            move = {
                set_jumps = true,
            },
        })

        local select = require(
            "nvim-treesitter-textobjects.select"
        )

        local move = require(
            "nvim-treesitter-textobjects.move"
        )

        local map = vim.keymap.set

        -- Text objects
        map({ "x", "o" }, "af", function()
            select.select_textobject(
                "@function.outer", "textobjects"
            )
        end, { desc = "Around function" })

        map({ "x", "o" }, "if", function()
            select.select_textobject(
                "@function.inner", "textobjects"
            )
        end, { desc = "Inside function" })

        map({ "x", "o" }, "aa", function()
            select.select_textobject(
                "@parameter.outer", "textobjects"
            )
        end, { desc = "Around parameter" })

        map({ "x", "o" }, "ia", function()
            select.select_textobject(
                "@parameter.inner", "textobjects"
            )
        end, { desc = "Inside parameter" })

        -- Navigation
        map({ "n", "x", "o" }, "]f", function()
            move.goto_next_start(
                "@function.outer", "textobjects"
            )
        end, { desc = "Next function" })

        map({ "n", "x", "o" }, "[f", function()
            move.goto_previous_start(
                "@function.outer", "textobjects"
            )
        end, { desc = "Previous function" })
    end,
}
