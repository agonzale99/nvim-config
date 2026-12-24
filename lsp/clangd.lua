return {
    cmd = { "clangd" },

    filetypes = {
        "c",
        "cpp",
    },

    root_markers = {
        ".clangd",
        "compile_commands.json",
        "compile_flags.txt",
        ".git",
        ".svn",
    },

    capabilities = require("blink.cmp").get_lsp_capabilities(),
}
