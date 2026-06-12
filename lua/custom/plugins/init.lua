-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

-- Iterate over all Lua files in the plugins directory and load them
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'custom', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if (type == 'file' or type == 'link') and file_name:match '%.lua$' and file_name ~= 'init.lua' then
    local module = file_name:gsub('%.lua$', '')
    require('custom.plugins.' .. module)
  end
end


-- from here on my stuff starts

local function gh(repo) return "https://github.com/" .. repo end

do
  -- all the lsp servers get installed and enabled here 
  local servers = {
    clangd = {},
    pyright = {},
    ts_ls = {},
    html = {},
    cssls = {},
  }

  vim.pack.add {
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }

  require('mason').setup {}

  local ensure_installed = vim.tbl_keys(servers or {})
  vim.list_extend(ensure_installed, {
    -- you can add other tools here that you want mason to insall
  })

  require("mason-tool-installer").setup {ensure_installed = ensure_installed }

  for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
  end

  -- if you add parsers try to do it here, so we can see what happens ;)
end


-- global indentation defaults
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- helper function for per-filetype indent
local function set_indent(width, expandtab)
  vim.opt_local.tabstop = width
  vim.opt_local.shiftwidth = width
  vim.opt_local.softtabstop = width
  vim.opt_local.expandtab = expandtab
end

-- per-filetype indentation overrides
vim.api.nvim_create_autocmd('FileType', {
  pattern = {"none"},
  callback = function()
    set_indent(4, true) -- 2 spaces with expandtab
  end,
})

-- my own keymaps yarrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr

vim.keymap.set('n', '<leader>k', vim.diagnostic.open_float, { desc = "show diagnostics" })


