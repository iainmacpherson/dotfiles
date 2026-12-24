# Custom nvim setup information

## Support for new languages
* LSP:
    * Add the language to the `ensure_installed` field in `mason.lua`. (check available languages with :Mason). May require installing additional tools.
      Installed servers are enabled automatically.
    * To change the default settings of a server, add a `vim.lsp.config("<name>", { ... })` call in `lsp/init.lua`.
      Neovim will also look in the lsp directory for lsp/<name>.lua to find language specific configs, so large changes can have their own file.
* Treesitter syntax: Add the language to the `install` list in `nvim-treesitter.lua`.


## Command Palette
Open the command palette with `<C-p>`. To add a command, add it to the list in `core/commands.lua`.

