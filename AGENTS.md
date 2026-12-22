# Neovim 配置说明（Agent 指南）

> 本文件面向 AI Agent / 协作者，描述当前 `~/.config/nvim` 的 LazyVim 配置结构。

## 概览

- 发行版：**LazyVim**（Neovim），基于 `folke/lazy.nvim` 插件管理器。
- 入口：`init.lua` 仅一行 `require("config.lazy")`，真正逻辑在 `lua/` 下。
- 插件锁定版本见 `lazy-lock.json`（提交哈希锁定，勿随意改）。

## 目录结构

```text
init.lua                 # 引导入口（只 require config.lazy）
lazyvim.json             # LazyVim 元信息 + extras 声明
.neoconf.json            # neodev/neoconf 的 Lua LSP 设置
stylua.toml              # 代码风格：2 空格缩进，列宽 120
lua/
  config/
    lazy.lua             # lazy.nvim 引导 + 插件 spec 导入
    options.lua          # 全局选项 + 字体检测
    keymaps.lua          # 自定义快捷键（当前为空，待扩展）
    autocmds.lua         # 自定义 autocmd（当前为空，待扩展）
  plugins/
    asm.lua              # 汇编语言支持（treesitter + asm-lsp）
    example.lua          # LazyVim 官方示例（开头 `return {}`，不生效）
```

## 已启用 Extras

- **Go**：`lazyvim.plugins.extras.lang.go`
- **Rust**：`lazyvim.plugins.extras.lang.rust`（rust-analyzer LSP 等）

## 自定义插件（`lua/plugins/`）

- `asm.lua`：
  - 为 `nvim-treesitter` 追加 `asm`、`nasm` 解析器。
  - 为 `nvim-lspconfig` 注册 `asm_lsp`，覆盖文件类型 `asm / nasm / vmasm`。

## 核心配置要点

- **options.lua**：检测系统是否安装 `Maple Mono NF CN` 字体（`fc-list` +
  常见字体目录扫描），存在则设置 `guifont`，否则静默跳过、不报错。
- **lazy.lua**：`spec` 导入 `LazyVim/LazyVim` 与本地 `plugins`；
  `defaults.lazy = false`（自定义插件默认立即加载）；
  `install.colorscheme = { "tokyonight", "habamax" }`；
  `checker.enabled = true` 定期检查更新（`notify=false`）；
  `performance.rtp.disabled_plugins` 禁用了 `gzip / tarPlugin / tohtml / tutor / zipPlugin`。
- **keymaps.lua / autocmds.lua**：均为空模板，新增内容写到这里（VeryLazy 自动加载）。

## 已锁定主要插件（`lazy-lock.json`）

blink.cmp、bufferline、catppuccin、conform、flash、gitsigns、grug-far、
lazydev、lualine、mason(+lspconfig)、mini.ai/icon/pairs、noice、nvim-lint、
nvim-lspconfig、nvim-treesitter(+textobjects)、nvim-ts-autotag、persistence、
snacks、todo-comments、tokyonight、trouble、ts-comments、which-key 等。

## Agent 操作约定

1. 新增插件：在 `lua/plugins/` 下新建 `.lua` 文件，返回 plugin spec 表。
2. 改快捷键 → `lua/config/keymaps.lua`；改自动命令 → `lua/config/autocmds.lua`。
3. 改动后无需手动更新 `lazy-lock.json`（`:Lazy sync` / 首次启动自动写入）。
4. 别删 `lazy.lua` 中的引导代码，它负责懒加载与插件更新检查。
5. 代码风格遵循 `stylua.toml`（2 空格、120 列宽）。
