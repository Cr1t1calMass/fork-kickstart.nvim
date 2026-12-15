-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

-- Iterate over all Lua files in the plugins directory and load them.
-- `vim.fs.dir()` iteration order is unspecified and must not be relied upon.
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'custom', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if (type == 'file' or type == 'link') and file_name:match '%.lua$' and file_name ~= 'init.lua' then
    local module = file_name:gsub('%.lua$', '')
    require('custom.plugins.' .. module)
  end
end

-- from here on my stuff starts

local function gh(repo) return 'https://github.com/' .. repo end

do
  -- all the lsp servers get installed and enabled here
  local servers = {
    clangd = {},
    pyright = {},
    ts_ls = {},
    html = {},
    cssls = {},
    shfmt = {},
    bashls = {},
    markdownlint = {},
    shellcheck = {},
    vale = {},
    prettier = {},
    ruff = {},
  }
  --[[
  vim.pack.add {
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }

  require('mason').setup {}

  ]]

  local ensure_installed = vim.tbl_keys(servers or {})
  vim.list_extend(ensure_installed, {
    -- you can add other tools here that you want mason to insall
  })

  require('mason-tool-installer').setup { ensure_installed = ensure_installed }

  for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
  end

  -- if you add parsers try to do it here, so we can see what happens ;)
end

-- global indentation defaults
-- vim.opt.tabstop = 4
-- vim.opt.shiftwidth = 4
-- vim.opt.softtabstop = 4
-- vim.opt.expandtab = true

-- helper function for per-filetype indent
local function set_indent(width, expandtab)
  vim.opt_local.tabstop = width
  vim.opt_local.shiftwidth = width
  vim.opt_local.softtabstop = width
  vim.opt_local.expandtab = expandtab
end

-- per-filetype indentation overrides
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'none' },
  callback = function()
    set_indent(4, true) -- 2 spaces with expandtab
  end,
})

-- my own keymaps yarrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr
vim.keymap.set('n', '<leader>k', vim.diagnostic.open_float, { desc = 'show diagnostics' })

-- adding a command to get to this config file
vim.api.nvim_create_user_command('MyConfig', function() vim.cmd 'edit ~/.config/nvim/lua/custom/plugins/init.lua' end, {})

-- adding a tag autocomplete tags  plugin
vim.pack.add { gh 'windwp/nvim-ts-autotag' }
require('nvim-ts-autotag').setup {
  opts = {
    -- Defaults
    enable_close = true, -- Auto close tags
    enable_rename = true, -- Auto rename pairs of tags
    enable_close_on_slash = false, -- Auto close on trailing </
  },
}

local clangd_allowlist = {
  vim.env.HOME .. '/.platformio/packages/toolchain-*/bin/*',
  '/usr/bin/*', -- if you want to allow all compilers installed here
  -- you can add other compiler directories here
}

---@type vim.lsp.Config
local clangd_config = {
  cmd = {
    'clangd',
    '--query-driver=' .. table.concat(clangd_allowlist, ','),
  },
  reuse_client = function(client, config)
    -- Neovim runs this function to decide whether an existing lsp client can be reused when you open a new buffer
    -- you can add custom logic here for when to actually reuse client instead of spawning a new one
    -- for example, only reuse client when working in PlatformIO projects containing platformio.ini
    --
    -- By default, Neovim reuses client if name and root_dir matches
    -- but when jumping into headers located outside the project, that isn't true
    -- so here we are always using the same client to keep the context from compile_commands.json
    -- for setups containing multiple unrelated C/C++ project you may want to add project specific logic instead
    return true
  end,

  -- you can configure other options for clangd here
}

vim.lsp.config('clangd', clangd_config)
vim.lsp.enable 'clangd'
