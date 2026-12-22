return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              hints = {
                parameterNames = false, -- 关闭参数名内联提示（例如 fmt.Println 中的 a:）
              },
            },
          },
        },
      },
    },
  },
}
