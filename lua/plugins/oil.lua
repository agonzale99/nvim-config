return {
    "stevearc/oil.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        default_file_explorer = true,

        view_options = {
            show_hidden = true,
        },
    },

    keys = {
        {
            "<leader>e",
            "<cmd>Oil<CR>",
            desc = "Open file explorer",
        },
        {
            "-",
            "<cmd>Oil<CR>",
            desc = "Open parent directory",
        },
    },
}
