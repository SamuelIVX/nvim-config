-- Check profile-owned entry points without falling back to system tools.
local commands = {
  ts_ls = "typescript-language-server",
  html = "vscode-html-language-server",
  cssls = "vscode-css-language-server",
  pyright = "pyright-langserver",
  clangd = "clangd",
  lua_ls = "lua-language-server",
  jdtls = "jdtls",
}

local M = {}

function M.server(data, name)
  local command = assert(commands[name], "Unknown server: " .. name)
  local path = vim.fs.joinpath(data, "mason", "bin", command)
  assert(vim.fn.executable(path) == 1, "Missing or non-executable Mason command: " .. path)
end

function M.parser(data, lang)
  local path = vim.fs.joinpath(data, "site", "parser", lang .. ".so")
  assert(vim.fn.filereadable(path) == 1, "Missing parser: " .. path)
  local loaded, reason = vim.treesitter.language.add(lang, { path = path })
  assert(loaded, reason or ("Unable to load parser: " .. path))
end

return M
