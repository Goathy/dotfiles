-- pack
vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig.git",           version = "master" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git", version = "main" },
  { src = "https://github.com/nvim-mini/mini.nvim.git",             version = "main" },
  { src = "https://github.com/mason-org/mason.nvim.git",            version = "main" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim.git",  version = "main" },
  { src = "https://github.com/b0o/SchemaStore.nvim.git",            version = "main" },
})

-- pre-setup
local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end

-- ui
require("vim._core.ui2").enable({ enable = true })

-- options
vim.opt.mouse = ""            -- disable mouse
vim.g.mapleader = " "         -- space leader key
vim.g.maplocalleader = " "    -- space leader key

vim.opt.number = true         -- Line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.cursorline = true     -- Highlight current line
vim.opt.wrap = false          -- Don't wrap lines
vim.opt.scrolloff = 10        -- Keep 10 lines above/below cursor
vim.opt.sidescrolloff = 8     -- Keep 8 columns left/right of cursor

vim.opt.tabstop = 2           -- Tab width
vim.opt.shiftwidth = 2        -- Indent width
vim.opt.softtabstop = 2       -- Soft tab stop
vim.opt.expandtab = true      -- Use spaces instead of tabs
vim.opt.smartindent = true    -- Smart auto-indenting
vim.opt.autoindent = true     -- Copy indent from current line

vim.opt.ignorecase = true     -- Case insensitive search
vim.opt.smartcase = true      -- Case sensitive if uppercase in search
vim.opt.hlsearch = false      -- Don't highlight search results
vim.opt.incsearch = true      -- Show matches as you type

vim.opt.termguicolors = true  -- Enable 24-bit colors
vim.opt.signcolumn = "yes"    -- Always show sign column
vim.opt.showmatch = true      -- Highlight matching brackets
vim.opt.matchtime = 2         -- How long to show matching bracket
vim.opt.cmdheight = 1         -- Command line height
vim.opt.showmode = false      -- Don't show mode in command line
vim.opt.pumheight = 10        -- Popup menu height
vim.opt.pumblend = 0          -- Popup menu transparency
vim.opt.pumborder = "rounded"
vim.opt.winblend = 0          -- Floating window transparency
vim.opt.completeopt = { "menu", "menuone", "noinsert", "fuzzy", "popup" }
vim.opt.conceallevel = 0      -- Hide * markup for bold and italic, but not markers with substitutions
vim.opt.confirm = true        -- Confirm to save changes before exiting modified buffer
vim.opt.concealcursor = ""    -- Don't hide cursor line markup
vim.opt.synmaxcol = 300       -- Syntax highlighting limit
vim.opt.ruler = false         -- Disable the default ruler
vim.opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
vim.opt.winminwidth = 5       -- Minimum window width
vim.opt.winborder = "rounded"
vim.opt.winminwidth = 5       -- Minimum window width
vim.o.autocomplete = false

vim.opt.backup = false                                      -- Don't create backup files
vim.opt.writebackup = false                                 -- Don't create backup before writing
vim.opt.swapfile = false                                    -- Don't create swap files
vim.opt.undofile = true                                     -- Persistent undo
vim.opt.undolevels = 10000
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")           -- Undo directory
vim.opt.updatetime = 300                                    -- Faster completion
vim.opt.timeoutlen = vim.g.vscode and 1000 or 300           -- Lower than default (1000) to quickly trigger which-key
vim.opt.ttimeoutlen = 0                                     -- Key code timeout
vim.opt.autoread = true                                     -- Auto reload files changed outside vim
vim.opt.autowrite = true                                    -- Auto save
vim.o.nrformats =
"blank"                                                     -- Treat numbers as signed or unsigned based on preceding whitespace

vim.opt.hidden = true                                       -- allow hidden buffers
vim.opt.errorbells = false                                  -- no error bells
vim.opt.backspace = { "indent", "eol", "start" }            -- better backspace behavior
vim.opt.autochdir = false                                   -- don't auto change directory
vim.opt.iskeyword:append("-")                               -- Treat dash as part of word
vim.opt.path:append("**")                                   -- include subdirectories in search
vim.opt.selection = "exclusive"                             -- Selection behavior
vim.opt.mouse = "a"                                         -- Enable mouse support
vim.opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus" -- Sync with system clipboard
vim.opt.modifiable = true                                   -- Allow buffer modifications
vim.opt.encoding = "UTF-8"                                  -- Set encoding

vim.opt.smoothscroll = true
vim.wo.foldmethod = "expr"
vim.opt.foldlevel = 99             -- Start with all folds open
vim.opt.formatoptions = "jcroqlnt" -- tcqj
vim.opt.grepformat = "%f:%l:%c:%m"
vim.opt.grepprg = "rg --vimgrep"

vim.opt.splitbelow = true -- Horizontal splits go below
vim.opt.splitright = true -- Vertical splits go right
vim.opt.splitkeep = "screen"

vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar" })

vim.opt.diffopt:append("linematch:60")

vim.opt.redrawtime = 10000
vim.opt.maxmempattern = 20000

vim.opt.jumpoptions = "view"
vim.opt.laststatus = 3    -- global statusline
vim.opt.list = false
vim.opt.linebreak = true  -- Wrap lines at convenient points
vim.opt.list = true       -- Show some invisible characters (tabs...
vim.opt.shiftround = true -- Round indent
vim.opt.shiftwidth = 2    -- Size of an indent
vim.opt.shortmess:append({ W = true, I = true, c = true, C = true })

vim.g.markdown_recommended_style = 0

vim.g.netrw_keepdir = 1
vim.g.netrw_winsize = 30
vim.g.netrw_banner = 1
vim.g.netrw_localcopydircmd = "cp -r"

-- plugins

----- mini.cmdline -----
local MiniCmdline = require("mini.cmdline")
MiniCmdline.setup({
  autocorrect = { enable = false },
  autocomplete = { enable = false }
})

----- mini.completion -----
local MiniCompletion = require("mini.completion")
MiniCompletion.setup({
  lsp_completion = {
    auto_setup = true,
  }
})

----- mini.notify -----
local MiniNotify = require("mini.notify")
MiniNotify.setup({
  content = {
    format = function(notify)
      return notify.msg
    end,
  },
})

---- mini.statusline ----
local MiniStatusline = require("mini.statusline")
MiniStatusline.setup({
  use_icons = false,
})

----- mini.diff -----
local MiniDiff = require("mini.diff")
MiniDiff.setup({
  view = {
    style = vim.go.number and "number" or "sign",
    signs = { add = "▒", change = "▒", delete = "▒" },
    priority = 199,
  },
  source = MiniDiff.gen_source.git({ index = false }),
  delay = {
    text_change = 200,
  },
  mappings = {
    apply = "<leader>hs",
    reset = "<leader>hr",
    textobject = "<leader>hs",
    goto_first = "[H",
    goto_prev = "[h",
    goto_next = "]h",
    goto_last = "]H",
  },
  options = {
    algorithm = "histogram",
    indent_heuristic = true,
    linematch = 60,
    wrap_goto = false,
  },
})

--- keymaps
vim.keymap.set({ "n" }, "<leader>th", function() MiniDiff.toggle_overlay(0) end);

----- mini.move -----
local MiniMove = require("mini.move")
MiniMove.setup({
  mappings = {
    left = "<M-h>",
    right = "<M-l>",
    down = "<M-j>",
    up = "<M-k>",

    line_left = "<M-h>",
    line_right = "<M-l>",
    line_down = "<M-j>",
    line_up = "<M-k>",
  },

  options = {
    reindent_linewise = true,
  },
})

----- mini.pick -----
local MiniPick = require("mini.pick")
MiniPick.setup({
  source = {
    show = MiniPick.default_show
  },
  window = { config = { width = vim.o.columns } }
})
local MiniExtra = require("mini.extra")
MiniExtra.setup()

--- keymaps
vim.keymap.set({ "n" }, "<leader>ff", MiniPick.builtin.files,
  { silent = true, noremap = true, desc = "[F]ind [f]iles" })
vim.keymap.set({ "n" }, "<leader>fg", MiniExtra.pickers.git_files,
  { silent = true, noremap = true, desc = "[F]ind [g]it files" })
vim.keymap.set({ "n" }, "<leader>fb", MiniPick.builtin.buffers,
  { silent = true, noremap = true, desc = "[F]ind [b]uffers" })
vim.keymap.set({ "n" }, "<leader>fh", MiniPick.builtin.help,
  { silent = true, noremap = true, desc = "[F]ind [h]elp tags" })
vim.keymap.set({ "n" }, "<leader>fq", function() MiniExtra.pickers.list({ scope = "quickfix" }) end,
  { silent = true, noremap = true, desc = "[F]ind [q]uickfix" })
vim.keymap.set({ "n" }, "<leader>ffg", MiniPick.builtin.grep_live,
  { silent = true, noremap = true, desc = "[F]ind [f]ind [g]rep" })
vim.keymap.set({ "n" }, "<leader>fd", function() MiniExtra.pickers.diagnostic() end,
  { silent = true, noremap = true, desc = "[F]ind [d]iagnostics" })

local ensure_installed = {
  "yaml", "luadoc", "json", "markdown", "toml",
  "dockerfile",
  "bash", "typescript", "javascript",
}

require("nvim-treesitter").setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
require("nvim-treesitter").install(ensure_installed)

require("mason").setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        }
    }
})
require("mason-lspconfig").setup({
  ensure_installed = {
    "yamlls", "jsonls", "marksman",
    "lua_ls", "gopls",
    "ts_ls", "eslint", "oxlint"
  }
})

--- keymaps ---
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
vim.keymap.set({ "n" }, "<leader>ft", ":PickTerm<cr>", { silent = true, noremap = true })

vim.keymap.set({ "n" }, "<leader>tu", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open({ command = "topleft 50vnew" })
  end,
  { silent = true, noremap = true, desc = "Toogle undotree" })

--- lsp ---
local bufmap = function(mode, rhs, lhs)
  vim.keymap.set(mode, rhs, lhs, { silent = true, noremap = true })
end

bufmap({ "i" }, "<C-Space>", function() vim.lsp.completion.get() end)
bufmap({ "n" }, "K", function() vim.lsp.buf.hover() end)
bufmap({ "n" }, "grr", function() MiniExtra.pickers.lsp({ scope = "references" }) end)
bufmap({ "n" }, "gri", function() MiniExtra.pickers.lsp({ scope = "implementation" }) end)
bufmap({ "n" }, "grn", function() vim.lsp.buf.rename() end)
bufmap({ "n" }, "gra", function() vim.lsp.buf.code_action() end)
bufmap({ "n" }, "gO", function() MiniExtra.pickers.lsp({ scope = "document_symbol" }) end)
bufmap({ "i", "s" }, "<C-s>", function() vim.lsp.buf.signature_help() end)

-- These are custom keymaps
bufmap({ "n" }, "gd", function() MiniExtra.pickers.lsp({ scope = "definition" }) end)
bufmap({ "n" }, "grd", function() MiniExtra.pickers.lsp({ scope = "declaration" }) end)
bufmap({ "n", "x" }, "gq", function() vim.lsp.buf.format({ async = true }) end)

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, MiniCompletion.get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

-- autocmds
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    vim.lsp.completion.enable(true, ev.data.client_id, ev.buf, {})
  end
})

vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  callback = function() vim.hl.on_yank() end,
  group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
}
)

vim.api.nvim_create_autocmd({ "WinLeave" }, {
  callback = function()
    vim.opt_local.cursorline = false
    vim.opt_local.cursorcolumn = false
  end,
})
vim.api.nvim_create_autocmd({ "WinEnter" }, {
  callback = function()
    vim.opt_local.cursorline = true
    vim.opt_local.cursorcolumn = true
  end,
})

-- open help in vertical split
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  command = "wincmd L",
})

-- auto resize splits when the terminal's window is resized
vim.api.nvim_create_autocmd("VimResized", { command = "wincmd =" })

-- auto close for terminal tab
vim.api.nvim_create_user_command("TabTerm", function()
  vim.cmd("tab terminal")
  local buf = vim.api.nvim_get_current_buf()
  vim.cmd("startinsert")
  vim.api.nvim_create_autocmd("TermClose", {
    buffer = buf,
    once = true,
    callback = function()
      vim.schedule(function()
        pcall(vim.api.nvim_buf_delete, buf, { force = true })
      end)
    end,
  })
end, {})

-- open terminals picker
vim.api.nvim_create_user_command("PickTerm", function()
  local items = {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == "terminal" then
      items[#items + 1] = { buf = buf, text = vim.api.nvim_buf_get_name(buf) }
    end
  end
  if #items == 0 then
    vim.notify("No available terminals", vim.log.levels.WARN)
    return
  end
  MiniPick.start({
    source = {
      name = "Terminals",
      items = items,
      choose = function(item)
        MiniPick.stop()
        vim.schedule(function()
          vim.cmd("tabnew")
          vim.api.nvim_win_set_buf(0, item.buf)
          vim.cmd("startinsert")
        end)
      end,
    },
  })
end, {})

-- lsp
vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  update_in_insert = false,
  serverity_sort = true,
  float = { border = "rounded", source = true, heder = "", prefix = "" },
  signs = {
    [vim.diagnostic.severity.ERROR] = "E ",
    [vim.diagnostic.severity.WARN] = "W ",
    [vim.diagnostic.severity.INFO] = "I ",
    [vim.diagnostic.severity.HINT] = "H ",
  },
  numhl = {
    [vim.diagnostic.severity.ERROR] = "ErrorMsg",
    [vim.diagnostic.severity.WARN] = "WarnMsg",
  },
})
