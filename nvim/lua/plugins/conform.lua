return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  dependencies = { "mason-org/mason.nvim" },
  opts = {
    formatters_by_ft = {
      javascript = { "oxfmt" },
      javascriptreact = { "oxfmt" },
      typescript = { "oxfmt" },
      typescriptreact = { "oxfmt" },
    },
    formatters = {
      oxfmt = {
        command = vim.fn.stdpath("data") .. "/mason/bin/oxfmt",
      },
    },
    default_format_opts = {
      lsp_format = "fallback",
    },
    format_on_save = {
      timeout_ms = 3000,
    },
  },
}
