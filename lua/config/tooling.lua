-- Single source of truth for everything installed per language.
-- Used by the plugin specs and by scripts/install.lua.
return {
  -- Treesitter parsers (syntax highlighting, indentation, folding).
  parsers = {
    "bash",
    "blade",
    "css",
    "diff",
    "dockerfile",
    "git_config",
    "gitcommit",
    "gitignore",
    "html",
    "javascript",
    "jsdoc",
    "json",
    "lua",
    "luadoc",
    "markdown",
    "markdown_inline",
    "php",
    "php_only",
    "phpdoc",
    "query",
    "regex",
    "scss",
    "sql",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "vue",
    "yaml",
  },

  -- Language servers (nvim-lspconfig names), installed through Mason.
  servers = {
    "cssls",
    "emmet_language_server",
    "eslint",
    "html",
    "intelephense", -- PHP / Laravel
    "jsonls",
    "lua_ls",
    "tailwindcss",
    "vtsls", -- JavaScript / TypeScript / React / Next
    "vue_ls",
  },

  -- Formatters (Mason package names) used by conform.nvim.
  tools = { "blade-formatter", "pint", "prettierd", "stylua" },
}
