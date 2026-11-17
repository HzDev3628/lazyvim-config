return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- TS/JS
        vtsls = {
          settings = {
            typescript = {
              inlayHints = {
                parameterNames = { enabled = "literals" },
                variableTypes = { enabled = false },
              },
            },
            javascript = {
              inlayHints = {
                parameterNames = { enabled = "all" },
                variableTypes = { enabled = true },
              },
            },
          },
        },

        -- Tailwind: cva() and cx()
        tailwindcss = {
          settings = {
            tailwindCSS = {
              experimental = {
                classRegex = {
                  { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                  { "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                },
              },
            },
          },
        },

        cssls = {
          settings = {
            css = { lint = { unknownAtRules = "ignore" } },
            scss = { lint = { unknownAtRules = "ignore" } },
            less = { lint = { unknownAtRules = "ignore" } },
          },
        },
        html = {},

        basedpyright = {
          settings = {
            basedpyright = { analysis = { typeCheckingMode = "standard" } },
          },
        },
      },
    },
  },
  {
    "nvim-cmp",
    dependencies = { "hrsh7th/cmp-emoji" },
    opts = function(_, opts)
      table.insert(opts.sources, { name = "emoji" })
    end,
  },
}
