return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-nvim-lsp",
  },
  opts = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    luasnip.config.set_config({ history = false })

    local lsp_kind = cmp.lsp.CompletionItemKind

    return {
      completion = { completeopt = "menu,menuone,noselect" },
      performance = { debounce = 0, throttle = 0, max_view_entries = 4 },
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      duplicates_default = 0,
      duplicates = {
        nvim_lsp = 1, -- prefer LSP; suppress duplicates from other sources
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_locally_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.locally_jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
      }),
      sources = cmp.config.sources({
        {
          name = "nvim_lsp",
          priority = 1000,
          entry_filter = function(entry)
            -- Prefer function signatures; drop method duplicates
            return entry:get_kind() ~= lsp_kind.Method
          end,
        },
      }, {
        { name = "path", priority = 500 },
        { name = "buffer", priority = 250 },
        { name = "luasnip", priority = 100 },
      }),
    }
  end,
  config = function(_, opts)
    require("cmp").setup(opts)
  end,
}
