return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kmp_lsp = {
          cmd = { "kmp-lsp" },
          -- Java 由 LazyVim 的 lang.java extra（jdtls）接管，避免双 LSP 同时挂载
          filetypes = { "kotlin", "swift" },
          root_markers = {
            "settings.gradle.kts",
            "settings.gradle",
            "build.gradle.kts",
            "build.gradle",
            "pom.xml",
            "workspace.json",
            "Package.swift",
            ".git",
          },
        },
      },
    },
  },
}
