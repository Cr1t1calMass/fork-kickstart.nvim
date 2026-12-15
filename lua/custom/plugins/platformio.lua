local function gh(repo) return "https://github.com/" .. repo end

vim.pack.add{
    gh "numToStr/FTerm.nvim",
    gh "sbatin/platformio.nvim",
}
