-- 1. Bootstrap lazy.nvim (automatically downloads the plugin manager if missing)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- 2. Configure global Neovim options for Vimwiki
vim.g.mapleader = " " -- Sets your Leader key to the Spacebar
vim.opt.termguicolors = true
vim.g.vimwiki_global_ext = 0 -- Prevents Vimwiki from hijacking normal .md files outside your wiki

-- 3. Setup lazy.nvim and load Vimwiki
require("lazy").setup({
  {
    "vimwiki/vimwiki",
    init = function()
      -- Configure Vimwiki to use Markdown format and save in your home folder
      vim.g.vimwiki_list = {
        {
          path = "/Storage/NFS/WordDocs/vimwiki/",
          syntax = "markdown",
          ext = ".md",
        },
      }
    end,
  },
})

-- 4. Enable syntax highlighting and filetype detection
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")
vim.cmd("colorscheme habamax")
vim.treesitter.language.register('markdown', 'vimwiki')
