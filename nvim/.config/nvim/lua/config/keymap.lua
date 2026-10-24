vim.keymap.set({ "n" }, "<leader>th", function() require("mini.diff").toggle_overlay(0) end);

vim.keymap.set("n", "<leader>gs", vim.cmd.Git)
vim.keymap.set("n", "gu", ":diffget //2<CR>")
vim.keymap.set("n", "gh", ":diffget //3<CR>")

vim.keymap.set({ "n" }, "<leader>ff", require("mini.pick").builtin.files,
  { silent = true, noremap = true, desc = "[F]ind [f]iles" })
vim.keymap.set({ "n" }, "<leader>fg", require("mini.extra").pickers.git_files,
  { silent = true, noremap = true, desc = "[F]ind [g]it files" })
vim.keymap.set({ "n" }, "<leader>fb", require("mini.pick").builtin.buffers,
  { silent = true, noremap = true, desc = "[F]ind [b]uffers" })
vim.keymap.set({ "n" }, "<leader>fh", require("mini.pick").builtin.help,
  { silent = true, noremap = true, desc = "[F]ind [h]elp tags" })
vim.keymap.set({ "n" }, "<leader>fq", function() require("mini.extra").pickers.list({ scope = "quickfix" }) end,
  { silent = true, noremap = true, desc = "[F]ind [q]uickfix" })
vim.keymap.set({ "n" }, "<leader>ffg", require("mini.pick").builtin.grep_live,
  { silent = true, noremap = true, desc = "[F]ind [f]ind [g]rep" })
vim.keymap.set({ "n" }, "<leader>fd", function() require("mini.extra").pickers.diagnostic() end,
  { silent = true, noremap = true, desc = "[F]ind [d]iagnostics" })
vim.keymap.set({ "n" }, "<leader>mf", function() require("mini.files").open() end,
  { silent = true, noremap = true, desc = "[M]ini [f]iles" })

vim.keymap.set({ "i" }, "jk", "<esc>", { silent = true, noremap = true, desc = "Exit insert mode" })
vim.keymap.set({ "n" }, "<esc>", ":noh<cr>", { silent = true, noremap = true })

vim.keymap.set({ "n" }, "j", function() return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "j" or "gj" end,
  { expr = true, silent = true })
vim.keymap.set({ "n" }, "k", function() return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "k" or "gk" end,
  { expr = true, silent = true })

vim.keymap.set({ "n" }, "<C-d>", "<C-d>zz")
vim.keymap.set({ "n" }, "<C-u>", "<C-u>zz")

vim.keymap.set({ "t" }, "<esc>", "<C-\\><C-n>", { silent = true, noremap = true })
vim.keymap.set({ "t" }, "jk", "<C-\\><C-n>", { silent = true, noremap = true })

vim.keymap.set({ "n" }, "]t", ":tabnext<cr>", { silent = true, noremap = true })
vim.keymap.set({ "n" }, "]T", ":tablast<cr>", { silent = true, noremap = true })
vim.keymap.set({ "n" }, "[t", ":tabprev<cr>", { silent = true, noremap = true })
vim.keymap.set({ "n" }, "[T", ":tabfirst<cr>", { silent = true, noremap = true })

vim.keymap.set({ "n" }, "[d", function() vim.diagnostic.jump({ count = -1 }) end, { silent = true, noremap = true })
vim.keymap.set({ "n" }, "]d", function() vim.diagnostic.jump({ count = 1 }) end, { silent = true, noremap = true })
vim.keymap.set({ "n" }, "<C-w>d", function() vim.diagnostic.open_float() end, { silent = true, noremap = true })
vim.keymap.set({ "n" }, "<leader>tt", ":TabTerm<cr>", { silent = true, noremap = true })

vim.keymap.set({ "n" }, "<leader>tu", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open({ command = "topleft 50vnew" })
  end,
  { silent = true, noremap = true, desc = "Toogle undotree" })
