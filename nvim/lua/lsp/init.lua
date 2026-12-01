-- Configure diagnostic display (errors/warnings highlighting in code)
vim.diagnostic.config({
  virtual_text = true, -- Show error messages inline
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✗",
      [vim.diagnostic.severity.WARN] = "⚠",
      [vim.diagnostic.severity.INFO] = "➤",
      [vim.diagnostic.severity.HINT] = "ℹ",
    },
  },                       -- Show signs in the sign column (left gutter)
  underline = true,        -- Underline errors/warnings
  update_in_insert = false, -- Don't update diagnostics while typing
  severity_sort = true,    -- Sort diagnostics by severity
  float = {
    border = "rounded",    -- Border style for floating windows
    source = "always",     -- Always show source
    header = "",           -- No header
    prefix = "",           -- No prefix
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("my.lsp", {}),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    -- -- 補完の設定
    if client:supports_method("textDocument/completion") then
      -- 文字を入力する度に補完を表示（遅くなる可能性あり）
      local chars = {}
      for i = 32, 126 do
        table.insert(chars, string.char(i))
      end
      client.server_capabilities.completionProvider.triggerCharacters = chars
      -- 補完を有効化
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
    -- インレイヒント
    if client and client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end

    -- Tab/Shift-Tab で補完候補を移動
    local opts = { buffer = args.buf, noremap = true, silent = true }
    vim.keymap.set("i", "<Tab>", function()
      if vim.fn.pumvisible() == 1 then
        return "<C-n>"
      else
        return "<Tab>"
      end
    end, vim.tbl_extend("force", opts, { expr = true, desc = "Tab completion" }))

    vim.keymap.set("i", "<S-Tab>", function()
      if vim.fn.pumvisible() == 1 then
        return "<C-p>"
      else
        return "<S-Tab>"
      end
    end, vim.tbl_extend("force", opts, { expr = true, desc = "Shift-Tab completion" }))

    -- Enter で補完を確定
    vim.keymap.set("i", "<CR>", function()
      if vim.fn.pumvisible() == 1 then
        return "<C-y>"
      else
        return "<CR>"
      end
    end, vim.tbl_extend("force", opts, { expr = true, desc = "Enter completion confirm" }))
  end,
})

-- 補完設定: 候補を自動挿入しない（noinsert）、メニューを表示（menuone）、選択しない（noselect）
vim.opt.completeopt = { "menuone", "noinsert" }

