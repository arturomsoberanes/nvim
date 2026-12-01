local group = vim.api.nvim_create_augroup("user_config", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

-- Always land in the editor: `nvim .` opens an empty buffer inside that
-- folder instead of a directory listing or a sidebar.
autocmd("VimEnter", {
  group = group,
  callback = function()
    if vim.fn.argc() ~= 1 then return end
    local dir = vim.fn.argv(0) --[[@as string]]
    if vim.fn.isdirectory(dir) == 0 then return end
    local dir_buf = vim.api.nvim_get_current_buf()
    vim.fn.chdir(dir)
    vim.cmd("silent! argdelete *")
    vim.cmd.enew()
    if vim.api.nvim_buf_is_valid(dir_buf) then vim.api.nvim_buf_delete(dir_buf, { force = true }) end
    vim.cmd.echo("''")
  end,
})

-- Briefly highlight yanked text.
autocmd("TextYankPost", {
  group = group,
  callback = function() vim.hl.on_yank() end,
})

-- Reopen files where you left off.
autocmd("BufReadPost", {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].filetype == "gitcommit" then return end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Keep splits balanced when the terminal window is resized.
autocmd("VimResized", {
  group = group,
  command = "tabdo wincmd =",
})

-- PHP and Blade use 4 spaces (PSR-12). A project's .editorconfig still wins.
autocmd("FileType", {
  group = group,
  pattern = { "php", "blade" },
  callback = function(args)
    local ec = vim.b[args.buf].editorconfig
    if ec and (ec.indent_size or ec.tab_width) then return end
    vim.bo[args.buf].shiftwidth = 4
    vim.bo[args.buf].tabstop = 4
    vim.bo[args.buf].softtabstop = 4
  end,
})

-- Close helper windows with `q`.
autocmd("FileType", {
  group = group,
  pattern = { "help", "qf", "checkhealth", "man" },
  callback = function(args)
    vim.bo[args.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = args.buf, silent = true, desc = "Close" })
  end,
})
