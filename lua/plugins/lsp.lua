return {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { "mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  config = function()
    require("mason-lspconfig").setup()
    vim.lsp.config("clangd", {
      cmd = { "clangd", "--experimental-modules-support" },
    })
    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          check = {
            command = "clippy",
          },
        },
      },
    })
  end,
}
