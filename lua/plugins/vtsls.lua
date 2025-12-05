return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          settings = {
            vtsls = {
              tsserver = {
                experimental = {
                  completion = {
                    enableServerTriggerSuggest = true,
                  },
                },
              },
            },
            typescript = {
              inlayHints = {
                includeInlayParameterNameHints = "all",
                includeInlayVariableTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
              },
            },
            javascript = {
              inlayHints = {
                includeInlayParameterNameHints = "all",
                includeInlayVariableTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
              },
            },

            -- ⭐ 启用 HTML <script> 的组合语言支持
            -- 让 HTML LSP 正确注入 JS → vtsls 执行补全
            html = {
              embeddedLanguages = {
                javascript = true,
                typescript = true,
              },
            },
          },
        },
      },
    },
  },
}
