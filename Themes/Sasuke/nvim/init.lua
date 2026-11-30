-- =====================================================================
-- 1. GLOBAL VARIABLES & VIMWIKI CONFIGURATION
-- (CRITICAL: These MUST be defined before lazy.nvim loads the plugin!)
-- =====================================================================
vim.g.mapleader = " "         -- Sets your Leader key to the Spacebar
vim.g.vimwiki_global_ext = 0  -- Prevents Vimwiki from hijacking normal .md files outside your wiki

-- Force Vimwiki to recognize Markdown syntax natively
vim.g.vimwiki_list = {
  {
    path = "/Storage/NFS/WordDocs/vimwiki/",
    syntax = "markdown",
    ext = ".md",
  },
}

-- Fallback dictionary mappings to force Markdown interpretation
vim.g.vimwiki_ext2syntax = {
  [".md"] = "markdown",
  [".markdown"] = "markdown",
  [".mdown"] = "markdown",
}

-- =====================================================================
-- 2. BOOTSTRAP LAZY.NVIM
-- =====================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- =====================================================================
-- 3. PLUGIN INITIALIZATION
-- =====================================================================
require("lazy").setup({
  {
    "vimwiki/vimwiki",
    -- Leaving this empty because global variables are already set up top
  },
})
-- =====================================================================
-- 4. CORE TERMINAL & SYNTAX HIGHLIGHTING RULES
-- =====================================================================
vim.opt.termguicolors = true  -- Enforce true color terminal rendering
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")
vim.cmd("colorscheme habamax") -- Built-in dark theme baseline

-- Modern system-wide backspace behavior rules
vim.opt.backspace = {"indent", "eol", "start"}
vim.opt.conceallevel = 2

-- Overlays Markdown structural syntax and forces links to inherit header colors
vim.api.nvim_create_autocmd("FileType", {
  pattern = "vimwiki",
  callback = function()
    -- 1. Load standard markdown syntax
    vim.cmd("runtime! syntax/markdown.vim")

    -- 2. Define clear heading colors
    vim.api.nvim_set_hl(0, "VimwikiHeader1", { fg = "#b43a31", bold = true }) 
    vim.api.nvim_set_hl(0, "VimwikiHeader2", { fg = "#4b1d1e", bold = true }) 
    vim.api.nvim_set_hl(0, "VimwikiHeader3", { fg = "#eb725f", bold = true }) 

    -- 3. FORCE INJECTION: Track links only when they sit behind heading markers (#)
    -- and explicitly inject these custom syntax rules into ALL underlying groups.
	vim.cmd([[syntax match VimwikiHeader1LinkText /\%(^#\s\+.*\[\[\)\@<=.\{-}\%(\]\]\)\@=/ containedin=ALL]])
    	vim.cmd([[syntax match VimwikiHeader2LinkText /\%(^##\s\+.*\[\[\)\@<=.\{-}\%(\]\]\)\@=/ containedin=ALL]])
    	vim.cmd([[syntax match VimwikiHeader3LinkText /\%(^###\s\+.*\[\[\)\@<=.\{-}\%(\]\]\)\@=/ containedin=ALL]])
    -- 4. Match the text inside the brackets directly to your header color codes
    vim.api.nvim_set_hl(0, "VimwikiHeader1LinkText", { fg = "#b43a31", bold = true, underline = false })
    vim.api.nvim_set_hl(0, "VimwikiHeader2LinkText", { fg = "#4b1b1e", bold = true, underline = false })
    vim.api.nvim_set_hl(0, "VimwikiHeader3LinkText", { fg = "#eb725f", bold = true, underline = false })
  end,
})
vim.opt.termguicolors = true

vim.api.nvim_set_hl(0, "Normal", {fg = "#b1e1e0", bg = "#5b60c8"})
vim.api.nvim_set_hl(0, "NormalFloat", {fg = "#9caa88", bg = "#4b1d1e"})
vim.api.nvim_set_hl(0, "Comment", {fg = "#b43a31", bg = "#4b1d1e"})
