vim.o.tabstop = 4

local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO)
end

local function run_cmd(cmd, opts)
  opts = opts or {}
  local on_exit = opts.on_exit or function() end
  local cwd = opts.cwd or vim.fn.getcwd()

  vim.system(cmd, { text = true, cwd = cwd }, function(result)
    vim.schedule(function()
      on_exit(result)
    end)
  end)
end

local function get_module_root()
  local filepath = vim.api.nvim_buf_get_name(0)
  local dir = vim.fn.fnamemodify(filepath, ":h")
  while dir ~= "/" do
    if vim.fn.filereadable(dir .. "/go.mod") == 1 then
      return dir
    end
    dir = vim.fn.fnamemodify(dir, ":h")
  end
  return vim.fn.getcwd()
end

local function set_quickfix(title, result, efm)
  vim.fn.setqflist({}, "r", {
    title = title,
    lines = vim.split((result.stderr or result.stdout), "\n", { trimempty = true }),
    efm = table.concat(efm, ",")
  })
  local items = vim.fn.getqflist()
  vim.fn.setqflist(vim.tbl_filter(function(it) return it.valid == 1 end, items))
end

vim.api.nvim_buf_create_user_command(0, "GoDoc", function(opts)
  if opts.args == "" then
    -- Try to get word under cursor
    local word = vim.fn.expand("<cword>")
    if word == "" then
      notify("Usage: GoDoc <symbol>", vim.log.levels.WARN)
      return
    end
    opts.args = word
  end
  vim.cmd("tabnew | terminal go doc " .. opts.args)
end, { nargs = "?", desc = "go doc <symbol>" })

vim.api.nvim_buf_create_user_command(0, "GoVet", function(opts)
  local args = opts.args ~= "" and opts.args or "./..."
  notify("Running: go vet " .. args)
  run_cmd({ "go", "vet", args }, {
    cwd = get_module_root(),
    on_exit = function(result)
      if result.code == 0 then
        notify("go vet: no issues found")
      else
        notify("go vet: issues found", vim.log.levels.WARN)
        set_quickfix(
          "go vet", result,
          {
            "vet: %f:%l:%c: %m",
            "%f:%l:%c: %m",
            "%f:%l: %m"
          }
        )
      end
    end,
  })
end, { nargs = "?", desc = "go vet" })

vim.api.nvim_buf_create_user_command(0, "GoTest", function(opts)
    local args = opts.args ~= "" and opts.args or "./..."
    local cmd_str = "go test -v " .. args
    vim.cmd("tabnew | terminal " .. cmd_str)
end, { nargs = "?", desc = "go test" })
