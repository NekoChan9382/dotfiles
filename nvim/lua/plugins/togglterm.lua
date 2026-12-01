return {
    "akinsho/toggleterm.nvim",
    config = true,
    keys = {
        {mode = "n", "<C-t>", "<cmd>ToggleTerm<CR>", desc = "ToggleTermをトグルする"},
        {mode = "t", "<C-t>", "<cmd>ToggleTerm<CR>", desc = "ToggleTermをトグルする"},
    },
}