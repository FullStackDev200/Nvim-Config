require('blink.cmp').setup({
  snippets = { preset = "luasnip" },
  cmdline = { enabled = true, completion = { ghost_text = { enabled = false }, } },
  appearance = { nerd_font_variant = "normal" },
  fuzzy = {
    implementation = "prefer_rust",
    sorts = {
      "exact",
      "score",
      "sort_text",
    },
  },

  sources = {
    default = { "snippets", "lsp", "buffer", "path" },
    providers = {
      buffer = {
        opts = {
          get_bufnrs = function()
            return vim.tbl_filter(function(bufnr)
              return vim.bo[bufnr].buftype == ''
            end, vim.api.nvim_list_bufs())
          end
        }
      }
    }
  },

  keymap = {
    preset = "default",
    ["<CR>"] = { "accept", "fallback" },
    ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
  },

  completion = {
    ghost_text = { enabled = false },
    documentation = {
      auto_show = false,
      auto_show_delay_ms = 200,
      window = { border = "single" },
    },

    -- from nvchad/ui plugin
    -- exporting the ui config of nvchad blink menu
    -- helps non nvchad users
    -- menu = require("nvchad.blink").menu,
  },
})
