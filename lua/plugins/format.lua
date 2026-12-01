-- Format on save, only with formatters the project actually uses, so files in
-- unrelated repos (e.g. WordPress) are never reformatted by surprise.
local function project_has(ctx, markers) return vim.fs.root(ctx.dirname, markers) ~= nil end

local prettier = { "prettierd" }

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "x" },
        desc = "Format file / selection",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        php = { "pint" },
        blade = { "blade-formatter" },
        javascript = prettier,
        javascriptreact = prettier,
        typescript = prettier,
        typescriptreact = prettier,
        vue = prettier,
        css = prettier,
        scss = prettier,
        html = prettier,
        json = prettier,
        jsonc = prettier,
        yaml = prettier,
        markdown = prettier,
      },
      formatters = {
        prettierd = { require_cwd = true },
        stylua = { require_cwd = true },
        pint = {
          condition = function(_, ctx) return project_has(ctx, { "pint.json", "artisan" }) end,
        },
        ["blade-formatter"] = {
          condition = function(_, ctx)
            return project_has(ctx, { ".bladeformatterrc", ".bladeformatterrc.json", "artisan" })
          end,
        },
      },
      format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end
        return { timeout_ms = 1500, lsp_format = "never" }
      end,
    },
  },
}
