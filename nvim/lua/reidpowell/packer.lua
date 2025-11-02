-- packer, I should probably change to a different package manager later

-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'
  use 'nvim-treesitter/nvim-treesitter'
  use 'savq/melange-nvim'
  use 'neovim/nvim-lspconfig'
  use 'hrsh7th/cmp-nvim-lsp'
  use 'hrsh7th/cmp-buffer'
  use 'hrsh7th/cmp-path'
  use 'hrsh7th/cmp-cmdline'
  use 'hrsh7th/nvim-cmp'
  use {
  "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
    }
  }
  use {
  'VonHeikemen/lsp-zero.nvim',
  branch = 'v2.x',
  requires = {
    -- LSP Support
    {'neovim/nvim-lspconfig'},             -- Required
    {'williamboman/mason.nvim'},           -- Optional
    {'williamboman/mason-lspconfig.nvim'}, -- Optional

    -- Autocompletion
    {'hrsh7th/nvim-cmp'},     -- Required
    {'hrsh7th/cmp-nvim-lsp'}, -- Required
    {'L3MON4D3/LuaSnip'},     -- Required
  }
}
use {
  'nvim-telescope/telescope.nvim', tag = '0.1.2',
-- or                            , branch = '0.1.x',
  requires = { {'nvim-lua/plenary.nvim'} }
}
use 'andweeb/presence.nvim'
use 'mbbill/undotree'
use 'rktjmp/lush.nvim'
use 'ThePrimeagen/harpoon'
use {
  'nvim-lualine/lualine.nvim',
  requires = { 'nvim-tree/nvim-web-devicons', opt = true }
}
use 'elvessousa/sobrio'
use 'oxfist/night-owl.nvim'
use 'onsails/lspkind.nvim'
use 'rcarriga/nvim-notify'
use {
    'yagiziskirik/AirSupport.nvim',
    requires = {
        {'nvim-telescope/telescope.nvim'},
        {'nvim-lua/plenary.nvim'},
    }
}
use {'michaelb/sniprun', run = 'sh ./install.sh'}
use {"akinsho/toggleterm.nvim", tag = "*", config = function()
    require("toggleterm").setup()
end}
use 'gennaro-tedesco/nvim-peekup'
use { "catppuccin/nvim", as = "catppuccin" }
use {
    'doctorfree/cheatsheet.nvim',
    requires = {
        {'nvim-telescope/telescope.nvim'},
        {'nvim-lua/popup.nvim'},
        {'nvim-lua/plenary.nvim'},
    }
}
use {'rachartier/tiny-inline-diagnostic.nvim'}
use {'rebelot/kanagawa.nvim'}
use {'XXiaoA/atone.nvim'}
end)
