return {
    "neovim/nvim-lspconfig",
    lazy = false, -- Neovim needs the server configs at startup
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
    },
}
