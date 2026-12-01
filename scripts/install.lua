-- Headless bootstrap for a new machine: installs plugins, treesitter parsers,
-- language servers and formatters, waits for all of them, then exits.
--
-- Usage: nvim --headless -c "luafile scripts/install.lua"
local tooling = require("config.tooling")
local TIMEOUT_MS = 15 * 60 * 1000

local function log(msg) io.stdout:write(msg .. "\n") end

local function main()
  require("lazy").sync({ wait = true, show = false })
  require("lazy").load({ plugins = { "nvim-treesitter", "mason.nvim", "mason-lspconfig.nvim" } })

  log("Installing treesitter parsers...")
  require("nvim-treesitter").install(tooling.parsers):wait(TIMEOUT_MS)

  log("Installing language servers and formatters...")
  local registry = require("mason-registry")
  registry.refresh()
  local to_package = require("mason-lspconfig").get_mappings().lspconfig_to_package
  local names = vim.deepcopy(tooling.tools)
  for _, server in ipairs(tooling.servers) do
    table.insert(names, to_package[server] or server)
  end

  local packages = {}
  for _, name in ipairs(names) do
    local ok, pkg = pcall(registry.get_package, name)
    if not ok then
      log("  ! unknown Mason package: " .. name)
    else
      table.insert(packages, pkg)
      -- Mason's own startup hook may already be installing some of these.
      if not pkg:is_installed() and not pkg:is_installing() then
        log("  + " .. name)
        pkg:install()
      end
    end
  end

  vim.wait(TIMEOUT_MS, function()
    for _, pkg in ipairs(packages) do
      if pkg:is_installing() then return false end
    end
    return true
  end, 500)

  local failed = false
  for _, pkg in ipairs(packages) do
    local installed = pkg:is_installed()
    failed = failed or not installed
    log(string.format("  %s %s", installed and "✓" or "✗", pkg.name))
  end
  return not failed
end

local ok, result = xpcall(main, debug.traceback)
if not ok then log("Install failed:\n" .. tostring(result)) end
vim.cmd(ok and result and "qa!" or "cquit!")
