return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "uts" },
        },
        ts_ls = {
          filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "uts" },
        },
      },
    },
  },
}
