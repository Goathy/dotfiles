require("nvim-treesitter").setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
require("nvim-treesitter").install({
  "yaml", "json", "markdown", "markdown-inline", "toml", "vimdoc",
  "dockerfile",
  "bash", "fish",
  "lua", "luadoc",
  "typescript", "javascript",
  "go", "gomod", "gosum", "gowork", "gotmpl"
})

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

local bufmap = function(mode, rhs, lhs)
  vim.keymap.set(mode, rhs, lhs, { silent = true, noremap = true })
end

local MiniExtra = require("mini.extra")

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
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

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
