-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.relativenumber = true

-- Windows: System32\find.exe shadows GNU find, which breaks agent shell commands.
-- Put Git's GNU tools first on PATH for this nvim session only.
if vim.fn.has("win32") == 1 then
  local gnu = [[C:\Program Files\Git\usr\bin]]
  if vim.fn.isdirectory(gnu) == 1 then
    vim.env.PATH = gnu .. ";" .. vim.env.PATH
  end
end

-- tree-sitter CLI (npm shim .cmd can't be spawned by nvim; use its real dir)
if vim.fn.has("win32") == 1 then
  local ts = vim.fn.expand("~") .. [[\AppData\Roaming\npm\node_modules\tree-sitter-cli]]
  if vim.fn.isdirectory(ts) == 1 then
    vim.env.PATH = ts .. ";" .. vim.env.PATH
  end
end
