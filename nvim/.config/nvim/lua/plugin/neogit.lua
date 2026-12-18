local NeoGit = require("neogit")

NeoGit.setup()

local DiffView = require("diffview")

DiffView.setup({
  use_icons = false,
  view = {
    merge_tool = {
      layout = "diff3_mixed",
      disable_diagnostics = true,
      winbar_info = true,
    },
  }
})
