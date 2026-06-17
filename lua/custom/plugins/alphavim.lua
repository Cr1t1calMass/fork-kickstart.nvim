local function gh(repo) return "https://github.com/" .. repo end


vim.pack.add {
    gh 'goolord/alpha-nvim',
    gh 'nvim-tree/nvim-web-devicons',
    gh 'nvim-mini/mini.icons'
}

require("alpha").setup(require("alpha.themes.dashboard").config)
