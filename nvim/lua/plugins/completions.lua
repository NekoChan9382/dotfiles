return {
  {
    "hrsh7th/nvim-cmp",
    lazy = true,
    config = function()
      require("config.completions")
    end,
  },
  {
    "hrsh7th/cmp-vsnip",
    lazy = true,
  },
  -- {
  --   "zbirenbaum/copilot-cmp",
  --   lazy = true,
  --   dependencies = {
  --     "hrsh7th/nvim-cmp",
  --     "zbirenbaum/copilot.lua",
  --   },
  --   config = function()
  --     require("copilot_cmp").setup()
  --   end,
  -- },
  {
    "hrsh7th/cmp-nvim-lsp",
    lazy = true,
  },
  {
    "hrsh7th/cmp-nvim-lsp-signature-help",
    lazy = true,
  },
  {

    "hrsh7th/cmp-buffer",
    lazy = true,
  },
  {
    "hrsh7th/cmp-cmdline",
    lazy = true,
  },
  {
    "hrsh7th/cmp-path",
    lazy = true,
  },
  {
    "hrsh7th/cmp-nvim-lua",
  }
}
