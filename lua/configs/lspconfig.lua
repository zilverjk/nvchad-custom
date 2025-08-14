require("nvchad.configs.lspconfig").defaults()

local servers = {
  eslint = require "configs.lsp.eslint",
  ["typescript-language-server"] = require "configs.lsp.ts_ls",
  ["lua-language-server"] = require "configs.lsp.lua_ls",
}

for name, opts in pairs(servers) do
  vim.lsp.enable(name)
  vim.lsp.config(name, opts)
end
