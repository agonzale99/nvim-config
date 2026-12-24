
return {
    "nvim-telescope/telescope.nvim",

    dependencies = {
        "nvim-lua/plenary.nvim",
    },

    cmd = "Telescope",

    opts = {
        defaults = {
            layout_strategy = "horizontal",

            layout_config = {
                width = 0.90,
                height = 0.85,
                preview_width = 0.55,
            },

            sorting_strategy = "ascending",

            path_display = {
                "truncate",
            },
        },
    },

    keys = {
        {
            "<leader>ff",
            "<cmd>Telescope find_files<CR>",
            desc = "Find files",
        },
        {
            "<leader>fg",
            "<cmd>Telescope live_grep<CR>",
            desc = "Search project text",
        },
        {
            "<leader>fb",
            "<cmd>Telescope buffers<CR>",
            desc = "Find buffers",
        },
        {
            "<leader>fh",
            "<cmd>Telescope help_tags<CR>",
            desc = "Search documentation",
        },
        {
            "<leader>fr",
            "<cmd>Telescope oldfiles<CR>",
            desc = "Recent files",
        },
        {
            "<leader>fw",
            "<cmd>Telescope grep_string<CR>",
            desc = "Search word under cursor",
        },
        {
            "<leader>fs",
            "<cmd>Telescope lsp_document_symbols<CR>",
            desc = "Find document symbols",
        },
        {
            "<leader>fS",
            "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>",
            desc = "Find workspace symbols",
        },
        {
            "<leader>fl",
            "<cmd>Telescope lsp_references<CR>",
            desc = "Find symbol references",
        },
        {
            "<leader>fd",
            "<cmd>Telescope diagnostics<CR>",
            desc = "Find diagnostics",
        },
        },
}

