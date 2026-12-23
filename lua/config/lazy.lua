local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Install lazy.nvim if it does not exist
if not vim.uv.fs_stat(lazypath) then
    local output = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stabbl",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        error("Failed to install lazy.nvim:\n" .. output)
    end
end

-- Add lazy.nvim to the runtime path
vim.opt.rtp:prepend(lazypath)

-- Initialise the plugin manager
require("lazy").setup({
    spec = {
        { import = "plugins" },
    },
})

