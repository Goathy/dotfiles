vim.opt_local.expandtab = true
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2

vim.cmd.compiler("tsc")
vim.opt_local.makeprg = "npx tsc --noEmit"

vim.keymap.set({ "n" }, "<leader>sa", ":LspTypescriptSourceAction<CR>", { silent = true, noremap = true, desc = "Invoke Lsp source actions" })
