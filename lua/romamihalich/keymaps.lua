vim.keymap.set("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<C-h>", "<c-w>h")
vim.keymap.set("n", "<C-l>", "<c-w>l")
vim.keymap.set("n", "<C-j>", "<c-w>j")
vim.keymap.set("n", "<C-k>", "<c-w>k")
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", "p", "\"_dP")

vim.keymap.set("", "<X1Mouse>", "<C-O>")
vim.keymap.set("", "<X2Mouse>", "<C-I>")

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

vim.keymap.set("n", "<leader>H", "<cmd>cd %:p:h | pwd<CR>", { desc = "Cd here" })

vim.keymap.set("n", "<C-n>", vim.cmd.cnext);
vim.keymap.set("n", "<C-p>", vim.cmd.cprev);

vim.keymap.set("n", "n", "nzz");
vim.keymap.set("n", "N", "Nzz");

vim.keymap.set("n", "<leader>cl", function()
    local filePath = vim.fn.expand("%")
    local lineNbr = vim.fn.line(".")
    local location = filePath .. ":" .. lineNbr
    vim.fn.setreg("+", location)
end, { desc = "Copy location" })

-- for herdr
vim.keymap.set("n", "<C-BS>", "<C-w>h")
vim.keymap.set("n", "<C-CR>", "<C-w>j")

vim.keymap.set("n", "<Esc>", function()
  local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
  local has_cursors = #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0

  if has_cursors then
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1) -- clears cursors & saves for gQ
  else
    vim.cmd("nohlsearch")
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
  end
end, { desc = "Clear multicursors or search highlight" })
