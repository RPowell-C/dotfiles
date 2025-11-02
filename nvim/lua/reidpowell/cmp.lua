-- auto completion

local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  sources = {
    {name = 'nvim_lsp'},
  },
  formatting = {
      mode = "symbol_text",
      fields = { "kind", "abbr", "menu" },
      format = function(entry, vim_item)
      local kind = require("lspkind").cmp_format({ mode = "symbol_text", maxwidth = 50 })(entry, vim_item)
      local strings = vim.split(kind.kind, "%s", { trimempty = true })
      kind.kind = " " .. (strings[1] or "") .. " "
      kind.menu = "    (" .. (strings[2] or "") .. ")"

      return kind
  end,
  },
  window = {
      completion = cmp.config.window.bordered({
          winhighlight = 'Normal:NormalFloat'}),
  },
  preselct = 'item',
  completion = {
    completeopt = 'menu,menuone,noinsert'
    },
  mapping = {
    ['<tab>'] = cmp.mapping.confirm({select = false}),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<Up>'] = cmp.mapping.select_prev_item({behavior = 'select'}),
    ['<Down>'] = cmp.mapping.select_next_item({behavior = 'select'}),
    ['<C-p>'] = cmp.mapping(function()
      if cmp.visible() then
        cmp.select_prev_item({behavior = 'insert'})
      else
        cmp.complete()
      end
    end),
    ['<C-n>'] = cmp.mapping(function()
      if cmp.visible() then
        cmp.select_next_item({behavior = 'insert'})
      else
        cmp.complete()
      end
    end),
  },
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
})
