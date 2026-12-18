vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig.git",           version = "master" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git", version = "main"   },
  { src = "https://github.com/nvim-mini/mini.nvim.git",             version = "main"   },
  { src = "https://github.com/mason-org/mason.nvim.git",            version = "main"   },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim.git",  version = "main"   },
  { src = "https://github.com/b0o/SchemaStore.nvim.git",            version = "main"   },
  { src = "https://github.com/m4xshen/hardtime.nvim.git",           version = "main"   },
  { src = "https://github.com/NeogitOrg/neogit.git",                version = "master" },
  { src = "https://github.com/sindrets/diffview.nvim.git",          version = "main"   },
  { src = "https://github.com/m00qek/baleia.nvim.git",              version = "main"   },
})

require("config")
require("plugin")
