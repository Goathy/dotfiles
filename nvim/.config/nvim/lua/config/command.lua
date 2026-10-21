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
