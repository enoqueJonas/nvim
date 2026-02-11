 
-- 1) Leader keys MUST be set before any mappings/plugins load
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 2) Bootstrap + load lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 3) Load plugins from: ~/.config/nvim/lua/enoquejonas/plugins/
require("lazy").setup({
  { import = "enoquejonas.plugins" },
})

-- 4) Load your core settings (options + keymaps)
require("enoquejonas.core.options")
require("enoquejonas.core.keymaps")
