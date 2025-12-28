local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "RRethy/nvim-base16",
    priority = 1000, 
  },
  
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, 
  },
})

local matugen_output = vim.fn.stdpath("config") .. "/generated.lua"

local function source_matugen()
  local f = io.open(matugen_output, "r")
  if f then
    io.close(f)
    dofile(matugen_output) 
  else
    pcall(vim.cmd, 'colorscheme base16-default-dark')
    print("Tema generado no encontrado, usando default.")
  end
end

local function reload_ui()
  source_matugen()
  
  require('lualine').setup({
    options = { theme = 'base16' } 
  })
end

vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    vim.schedule(reload_ui)
  end,
})

vim.opt.termguicolors = true 
vim.opt.number = true 

reload_ui()
