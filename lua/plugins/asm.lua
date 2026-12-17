return {
  -- Assembly syntax highlighting, indent and folds (GAS/MASM + NASM)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "asm", "nasm" },
    },
  },

  -- asm-lsp: language server for GAS/NASM/GO assembly (installed via mason as `asm-lsp`)
  -- Supports completion, hover, goto definition/references, document symbols.
  -- Add `.asm-lsp.toml` to a project to override compiler/diagnostic settings.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        asm_lsp = {
          -- Neovim detects `.nasm` as filetype `nasm`; asm-lsp handles NASM too.
          filetypes = { "asm", "nasm", "vmasm" },
        },
      },
    },
  },
}
