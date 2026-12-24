return {
    --"bluz71/vim-nightfly-guicolors",
    --"bluz71/vim-moonfly-colors", name = "moonfly",
    --"ellisonleao/gruvbox.nvim",
    --"savq/melange-nvim",
    "AlexvZyl/nordic.nvim",
    priority = 1000 ,
    config = function() --Load the color scheme
        vim.cmd([[colorscheme nordic]])
        vim.cmd([[hi WinSeparator guibg=bg]])
        vim.cmd([[hi SignColumn guibg=bg]])
        vim.cmd([[hi EndOfBuffer guifg=bg]])
    end,
}
