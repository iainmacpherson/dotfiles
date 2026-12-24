return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the plugin does not support lazy loading
    build = ":TSUpdate",
    config = function ()
        require("nvim-treesitter").install({  -- parsers
            "c",
            "cpp",
            "lua",
            "vim",
            "vimdoc",
            "go",
            "markdown",
            "python",
            "typescript",
            "javascript",
            "tsx",
            "matlab",
            "meson",
            "json",
            "xml",
            "csv",
            "groovy",
        })

        -- Use treesitter in each buffer that has a parser
        vim.api.nvim_create_autocmd("FileType", {
            callback = function (args)
                if pcall(vim.treesitter.start, args.buf) then
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end
}
