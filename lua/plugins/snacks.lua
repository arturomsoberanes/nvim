-- snacks.nvim: one plugin for search, the floating explorer, indent guides,
-- notifications and other small UI pieces.
return {
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true, timeout = 3000 },
      indent = { enabled = true, animate = { enabled = false } },
      words = { enabled = true },
      statuscolumn = { enabled = true },
      dashboard = { enabled = false }, -- always open straight into the editor
      scroll = { enabled = false },
      explorer = { enabled = true, replace_netrw = false },
      picker = {
        enabled = true,
        sources = {
          files = { hidden = true },
          explorer = {
            -- Floating window that closes itself once a file is opened.
            hidden = true,
            auto_close = true,
            jump = { close = true },
            layout = { preset = "default", preview = true },
          },
        },
      },
    },
    keys = {
      -- Search (old: <leader>pp files, <leader>ob buffers)
      { "<leader><space>", function() Snacks.picker.smart() end, desc = "Search everywhere" },
      { "<leader>pp", function() Snacks.picker.files() end, desc = "Find file" },
      { "<leader>ff", function() Snacks.picker.files() end, desc = "Find file" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Find text in project" },
      { "<leader>fw", function() Snacks.picker.grep_word() end, mode = { "n", "x" }, desc = "Find word under cursor" },
      { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
      { "<leader>ob", function() Snacks.picker.buffers() end, desc = "Open files" },
      { "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Symbols in file" },
      { "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "Symbols in project" },
      { "<leader>fc", function() Snacks.picker.commands() end, desc = "Commands" },
      { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
      { "<leader>fh", function() Snacks.picker.help() end, desc = "Help" },

      -- Explorer (old: <leader>nt)
      { "<leader>nt", function() Snacks.explorer() end, desc = "File explorer" },

      -- Code navigation
      { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Go to definition" },
      { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "Find usages" },
      { "gi", function() Snacks.picker.lsp_implementations() end, desc = "Go to implementation" },
      { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Go to type definition" },

      -- Problems
      { "<leader>xx", function() Snacks.picker.diagnostics() end, desc = "Problems in project" },
      { "<leader>xb", function() Snacks.picker.diagnostics_buffer() end, desc = "Problems in file" },

      -- Git
      { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Changed files" },
      { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git log" },
      { "<leader>gL", function() Snacks.picker.git_log_file() end, desc = "File history" },
      { "<leader>go", function() Snacks.gitbrowse() end, mode = { "n", "x" }, desc = "Open on GitHub" },

      -- Buffers
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Close file" },
      { "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Close other files" },
    },
  },
}
