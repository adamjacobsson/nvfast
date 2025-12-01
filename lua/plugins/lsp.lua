return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    require("mason").setup()

    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    local lspconfig = require("lspconfig")

    require("mason-lspconfig").setup({
      ensure_installed = {}, -- no auto-installed servers
      automatic_installation = false,
      handlers = {
        -- Only configure servers you add explicitly below
      },
    })

    -- Configure other servers here if desired, e.g.:
    -- lspconfig.tsserver.setup({ capabilities = capabilities })
  end,
}
