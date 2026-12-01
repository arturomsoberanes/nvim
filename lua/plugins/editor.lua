-- Editing helpers: jump, auto-pairs, surround and git signs.
return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
      modes = {
        search = { enabled = false },
        char = { enabled = false }, -- keep f/t/F/T as plain Vim motions
      },
    },
    keys = {
      -- Old easymotion habit: `ss` jumps anywhere on screen.
      { "ss", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Jump to text" },
    },
  },

  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },

  {
    "nvim-mini/mini.surround",
    event = "VeryLazy",
    opts = {
      -- vim-surround style mappings (ys / ds / cs), as in the old config.
      mappings = {
        add = "ys",
        delete = "ds",
        replace = "cs",
        find = "",
        find_left = "",
        highlight = "",
        update_n_lines = "",
        suffix_last = "",
        suffix_next = "",
      },
      search_method = "cover_or_next",
    },
    config = function(_, opts)
      require("mini.surround").setup(opts)
      pcall(vim.keymap.del, "x", "ys")
      vim.keymap.set(
        "x",
        "S",
        [[:<C-u>lua MiniSurround.add('visual')<CR>]],
        { silent = true, desc = "Surround selection" }
      )
      vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround line" })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "\u{f0da}" },
        topdelete = { text = "\u{f0da}" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc }) end
        map("n", "]h", function() gs.nav_hunk("next") end, "Next change")
        map("n", "[h", function() gs.nav_hunk("prev") end, "Previous change")
        map("n", "<leader>gp", gs.preview_hunk, "Preview change")
        map("n", "<leader>ga", gs.stage_hunk, "Stage change")
        map("n", "<leader>gr", gs.reset_hunk, "Undo change")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
        map("n", "<leader>gd", gs.diffthis, "Diff file")
      end,
    },
  },
}
