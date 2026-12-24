-- Change the Diagnostic symbols in the sign column (gutter)
local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = signs.Error,
            [vim.diagnostic.severity.WARN] = signs.Warn,
            [vim.diagnostic.severity.HINT] = signs.Hint,
            [vim.diagnostic.severity.INFO] = signs.Info,
        },
    },
    jump = {
        -- Show the diagnostic after a jump to it
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
        end,
    },
})

-- LSP related keymappings

local lsp_attach = function(args)
    local keymap = vim.keymap
    local opts = { noremap = true, silent = true, buffer = args.buf }

    -- set keybinds
    opts.desc = "Show LSP references"
    keymap.set("n", "<Leader>lsr", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

    opts.desc = "Show LSP definitions"
    keymap.set("n", "<Leader>lsd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

    opts.desc = "Show LSP implementations"
    keymap.set("n", "<Leader>lsi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

    opts.desc = "Show LSP type definitions"
    keymap.set("n", "<Leader>lst", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

    opts.desc = "Show buffer diagnostics"
    keymap.set("n", "<leader>lD", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

    opts.desc = "Show line diagnostics"
    keymap.set("n", "<leader>ld", vim.diagnostic.open_float, opts) -- show diagnostics for line

    opts.desc = "See code actions"
    keymap.set({ "n", "v" }, "<leader>lc", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

    opts.desc = "Smart rename"
    keymap.set("n", "<leader>r", vim.lsp.buf.rename, opts) -- smart rename

    opts.desc = "Go to declaration"
    keymap.set("n", "<Leader>lgd", vim.lsp.buf.declaration, opts) -- go to declaration

    opts.desc = "Go to previous diagnostic"
    keymap.set("n", "<leader>lgp", function() vim.diagnostic.jump({count=-1}) end, opts) -- jump to previous diagnostic in buffer

    opts.desc = "Go to next diagnostic"
    keymap.set("n", "<Leader>lgn", function() vim.diagnostic.jump({count=1}) end, opts) -- jump to next diagnostic in buffer

    opts.desc = "Show documentation at cursor"
    keymap.set("n", "<Leader>lk", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

    opts.desc = "Restart LSP"
    keymap.set("n", "<leader>lr", "<cmd>lsp restart<CR>", opts) -- mapping to restart lsp if necessary
end

vim.api.nvim_create_autocmd('LspAttach', {
    callback = lsp_attach,
})

-- Settings for all servers
vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- Language specific LSP settings override

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                -- recognize "vim" global
                globals = {"vim"},
            },
            workspace = {
                -- recognize runtime files
                library = {
                    [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                    [vim.fn.stdpath("config") .. "/lua"] = true,
                },
            },
        },
    },
})

vim.lsp.config("pyright", {
    -- With pull diagnostics, overlapping requests can clear the results when a file opens
    init_options = { disablePullDiagnostics = true },
})
