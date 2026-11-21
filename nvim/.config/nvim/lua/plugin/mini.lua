local MiniIcons = require('mini.icons')
MiniIcons.setup()

local MiniCmdline = require("mini.cmdline")
MiniCmdline.setup({
  autocorrect = { enable = false },
  autocomplete = { enable = false }
})

local MiniCompletion = require("mini.completion")
MiniCompletion.setup({
  lsp_completion = {
    auto_setup = true,
  }
})

local MiniNotify = require("mini.notify")
MiniNotify.setup({
  content = {
    format = function(notify)
      return notify.msg
    end,
  },
})

local MiniStatusline = require("mini.statusline")
MiniStatusline.setup({ use_icons = true })

local MiniStatuscolumn = require("mini.statuscolumn")
MiniStatuscolumn.setup()

local MiniDiff = require("mini.diff")
MiniDiff.setup({
  view = {
    style = vim.go.number and "number" or "sign",
    signs = { add = "+", change = "~", delete = "-" },
    priority = 199,
  },
  source = MiniDiff.gen_source.git({ index = false }),
  delay = { text_change = 200 },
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

local MiniMove = require("mini.move")
MiniMove.setup({
  mappings = {
    left = "<M-h>", right = "<M-l>",
    down = "<M-j>", up = "<M-k>",

    line_left = "<M-h>", line_right = "<M-l>",
    line_down = "<M-j>", line_up = "<M-k>",
  },
  options = { reindent_linewise = true },
})

local MiniPick = require("mini.pick")
MiniPick.setup({
  source = { show = MiniPick.default_show },
  window = { config = { width = vim.o.columns } }
})
local MiniExtra = require("mini.extra")
MiniExtra.setup()

local MiniFiles = require("mini.files")
MiniFiles.setup({})
