return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "nvim-java/nvim-java",
    lazy = false,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "nvim-java/nvim-java",
      "saghen/blink.cmp",
    },
    config = function()
      -- Must be called BEFORE enabling jdtls
      require("java").setup()

      -- Apply blink.cmp capabilities to ALL servers globally
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- Server-specific overrides
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        },
      })

      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "clangd",
          "ts_ls",
          "gopls",
          "pyright",
          "bashls",
          -- jdtls is installed & managed by nvim-java
        },
      })

      -- Enable all configured servers
      vim.lsp.enable({
        "lua_ls",
        "clangd",
        "ts_ls",
        "gopls",
        "pyright",
        "bashls",
        "jdtls",
      })
    end,
  },
}
