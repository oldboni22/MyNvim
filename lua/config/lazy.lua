-- Setup
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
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
--

local spec = {
  { import = "plugins" },
}

if vim.fn.filereadable(vim.fn.stdpath("config") .. "/.no-lsp") == 0 then
  table.insert(spec, { import = "lsp.plugins" })
end

require("lazy").setup({
  spec = spec,
})
