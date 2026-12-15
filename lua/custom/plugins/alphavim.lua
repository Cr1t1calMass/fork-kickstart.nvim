local function gh(repo) return "https://github.com/" .. repo end


vim.pack.add {
    gh 'nvim-tree/nvim-web-devicons',
    gh 'nvim-mini/mini.icons',
    gh 'goolord/alpha-nvim',
}

require("alpha").setup(require("alpha.themes.dashboard").config)
