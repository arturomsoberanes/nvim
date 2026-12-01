-- General keymaps. Plugin keymaps live next to each plugin spec in lua/plugins.
-- Rule: no ⌘/⌥ combinations, so the terminal (Warp) never intercepts them.
local map = vim.keymap.set

-- Habits carried over from the old Vimscript config
map("i", "jj", "<Esc>", { desc = "Exit insert mode" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Close window" })
map("n", "<leader>v", "<cmd>vsplit<cr>", { desc = "Split vertically" })
map("n", "<leader>>", "10<C-w>>", { desc = "Wider window" })
map("n", "<leader><lt>", "10<C-w><lt>", { desc = "Narrower window" })
map("n", "<leader>;", function()
  local line = vim.api.nvim_get_current_line()
  if not line:match(";%s*$") then vim.api.nvim_set_current_line((line:gsub("%s+$", "")) .. ";") end
end, { desc = "Append ; to line" })
map("n", "<leader>cc", "gcc", { remap = true, desc = "Toggle comment" })
map("x", "<leader>cc", "gc", { remap = true, desc = "Toggle comment" })
map("n", "<leader>pi", "<cmd>Lazy<cr>", { desc = "Plugins (Lazy)" })
map("n", "<leader>pm", "<cmd>Mason<cr>", { desc = "Tools (Mason)" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Open files behave like editor tabs
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous file" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next file" })

-- Editing
map("n", "<Esc>", "<cmd>nohlsearch<cr><Esc>", { desc = "Clear search highlight" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up (centered)" })
map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })
map("x", "J", ":move '>+1<cr>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "K", ":move '<-2<cr>gv=gv", { silent = true, desc = "Move selection up" })

-- Diagnostics
map("n", "[g", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous problem" })
map("n", "]g", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next problem" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Problems on this line" })

-- Toggles
map("n", "<leader>uf", function()
  vim.g.disable_autoformat = not vim.g.disable_autoformat
  vim.notify("Format on save " .. (vim.g.disable_autoformat and "disabled" or "enabled"))
end, { desc = "Toggle format on save" })
