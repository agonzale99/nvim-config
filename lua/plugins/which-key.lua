return {
    "folke/which-key.nvim",

    event = "VeryLazy",

    opts = {
        preset = "modern",

        delay = 300,

        spec = {
            { "<leader>s", group = "Windows" },
        },
    },
}
