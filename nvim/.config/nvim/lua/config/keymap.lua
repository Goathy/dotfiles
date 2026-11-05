local keymap = vim.keymap
local opts = { noremap = true, silent = true }

keymap.set({ "n" }, "<leader>th", function() require("mini.diff").toggle_overlay(0) end, opts);

keymap.set({ "n" }, "<leader>gs", vim.cmd.Git, opts)
keymap.set({ "n" }, "gu", ":diffget //2<CR>", opts)
keymap.set({ "n" }, "gh", ":diffget //3<CR>", opts)

keymap.set({ "n" }, "<leader>ff", require("mini.pick").builtin.files, opts)
keymap.set({ "n" }, "<leader>fg", require("mini.extra").pickers.git_files, opts)
keymap.set({ "n" }, "<leader>fb", require("mini.pick").builtin.buffers, opts)
keymap.set({ "n" }, "<leader>fh", require("mini.pick").builtin.help, opts)
keymap.set({ "n" }, "<leader>fq", function() require("mini.extra").pickers.list({ scope = "quickfix" }) end, opts)
keymap.set({ "n" }, "<leader>ffg", require("mini.pick").builtin.grep_live, opts)
keymap.set({ "n" }, "<leader>fd", function() require("mini.extra").pickers.diagnostic() end, opts)
keymap.set({ "n" }, "<leader>mf", function() require("mini.files").open() end, opts)

keymap.set({ "n" }, "<leader>yf", function ()
	local path = vim.fn.expand("%:.")
	vim.fn.setreg("+", path)
	vim.notify("Yanked: " .. path, vim.log.levels.INFO)
end, opts)
keymap.set({ "n" }, "<leader>yp", function ()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	vim.notify("Yanked: " .. path, vim.log.levels.INFO)
end, opts)

keymap.set({ "n" }, "<esc>", ":noh<cr>", opts)
-- keymap.set({ "i" }, "jk", "<esc>", opts)
-- keymap.set({ "t" }, "jk", "<C-\\><C-n>", opts)
keymap.set({ "t" }, "<esc>", "<C-\\><C-n>", opts)

vim.keymap.set({ "n" }, "j", function() return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "j" or "gj" end,
  { expr = true, noremap = true, silent = true })
vim.keymap.set({ "n" }, "k", function() return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "k" or "gk" end,
  { expr = true, noremap = true, silent = true })

keymap.set({ "n" }, "<C-d>", "<C-d>zz", opts)
keymap.set({ "n" }, "<C-u>", "<C-u>zz", opts)

keymap.set({ "n" }, "tt", ":TabTerm<cr>", opts)
keymap.set({ "n" }, "<tab>", ":tabnext<cr>", opts)
keymap.set({ "n" }, "<s-tab>", ":tabprev<cr>", opts)
keymap.set({ "n" }, "ss", ":split<cr>", opts)
keymap.set({ "n" }, "sv", ":vsplit<cr>", opts)
keymap.set({ "n" }, "sh", "<C-w>h", opts)
keymap.set({ "n" }, "sk", "<C-w>k", opts)
keymap.set({ "n" }, "sj", "<C-w>j", opts)
keymap.set({ "n" }, "sl", "<C-w>l", opts)

keymap.set({ "n" }, "[d", function() vim.diagnostic.jump({ count = -1 }) end, opts)
keymap.set({ "n" }, "]d", function() vim.diagnostic.jump({ count = 1 }) end, opts)
keymap.set({ "n" }, "<C-w>d", function() vim.diagnostic.open_float() end, opts)

keymap.set({ "n" }, "<leader>tu", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open({ command = "topleft 50vnew" })
  end, opts)
