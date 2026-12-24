return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 500
    end,

    config = function()
        local wk = require("which-key")
        wk.setup({
            plugins = {
                presets = {
                    operators = false, -- adds help for operators like d, y, ...
                    motions = false, -- adds help for motions
                    text_objects = false, -- help for text objects triggered after entering an operator
                },
            },
        })
        -- Leader based groups
        wk.add({
            { "<leader>l", group = "lsp", mode = { "n", "v" } },
            { "<leader>lg", group = "goto" },
            { "<leader>ls", group = "show" },
            { "<leader>s", group = "split" },
            { "<leader><tab>", group = "tabs" },
            { "<leader>e", group = "explorer" },
            { "<leader>f", group = "find" },
            { "<leader>v", group = "review", mode = { "n", "x" } },
        })
    end
}

