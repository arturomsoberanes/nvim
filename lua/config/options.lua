-- Editor options. The leader key must be set before lazy.nvim loads.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Unused providers and netrw are disabled: faster startup, and the file
-- explorer only ever opens on demand.
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local opt = vim.opt

-- UI
opt.number = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.showmode = false -- the statusline already shows the mode
opt.laststatus = 3 -- one global statusline
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.pumheight = 10
opt.fillchars = { eob = " " } -- hide "~" on empty lines
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.shortmess:append({ I = true, c = true }) -- no intro screen, no completion chatter
opt.splitright = true
opt.splitbelow = true
opt.smoothscroll = true

-- Editing
opt.mouse = "a"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.virtualedit = "block"
opt.confirm = true
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300

-- Folding is driven by treesitter; start with every fold open.
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Share the macOS clipboard (deferred because it is slow to initialise).
vim.schedule(function() opt.clipboard = "unnamedplus" end)

-- Laravel Blade templates.
vim.filetype.add({ pattern = { [".*%.blade%.php"] = "blade" } })
