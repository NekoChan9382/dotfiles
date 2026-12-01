local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

vim.g.mapleader = "<tab>"

map("i", "jj", "<Esc>", opts)
map("n", "<C-s>", "<cmd>w<CR>", opts)

function terminal_mappings()
  map("t", "<Esc>", "<C-\\><C-n>", opts)
end

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*toggleterm#*",
  callback = terminal_mappings,
})

