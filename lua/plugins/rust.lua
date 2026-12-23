return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        on_init = function(client)
          -- 关闭签名自动触发，保留 K 和手动签名帮助。
          local signature = client.server_capabilities.signatureHelpProvider
          if signature then
            signature.triggerCharacters = {}
          end
        end,
      },
    },
  },
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      -- auto_show 是全局布尔值，切换到其他语言时恢复原设置。
      local auto_show = opts.completion.documentation.auto_show
      vim.api.nvim_create_autocmd("User", {
        pattern = "BlinkCmpMenuOpen",
        callback = function()
          require("blink.cmp.config").completion.documentation.auto_show = auto_show and vim.bo.filetype ~= "rust"
        end,
      })
    end,
  },
}
