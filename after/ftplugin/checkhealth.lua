--- Fold the output of vim.lsp config.
vim.wo.foldenable = true
vim.wo.foldlevel = 0
vim.wo.foldmethod = "indent"

require("lib.keys").bmap("q", vim.cmd.bwipe, "Close")
