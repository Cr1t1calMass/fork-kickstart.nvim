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
  pattern = { 'none' },
  callback = function()
    set_indent(4, true) -- 2 spaces with expandtab
  end,
})

-- my own keymaps yarrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr
vim.keymap.set('n', '<leader>k', vim.diagnostic.open_float, { desc = 'show diagnostics' })

-- adding a command to get to this config file
vim.api.nvim_create_user_command('MyConfig', function() vim.cmd 'edit ~/.config/nvim/lua/custom/plugins/init.lua' end, {})

-- adding a tag autocomplete plugin
vim.pack.add { gh 'windwp/nvim-ts-autotag' }
require('nvim-ts-autotag').setup {
  opts = {
    -- Defaults
    enable_close = true, -- Auto close tags
    enable_rename = true, -- Auto rename pairs of tags
    enable_close_on_slash = false, -- Auto close on trailing </
  },
}

-- adding an image viewer plugin
vim.pack.add { gh '3rd/image.nvim' }
require('image').setup {
  backend = 'kitty', -- or "ueberzug" or "sixel"
  processor = 'magick_cli', -- or "magick_rock"
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = 'popup', -- or "inline"
      floating_windows = false, -- if true, images will be rendered in floating markdown windows
      filetypes = { 'markdown', 'vimwiki' }, -- markdown extensions (ie. quarto) can go here
    },
    asciidoc = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = 'popup',
      floating_windows = false,
      filetypes = { 'asciidoc', 'adoc' },
    },
    neorg = {
      enabled = true,
      filetypes = { 'norg' },
    },
    rst = {
      enabled = true,
    },
    typst = {
      enabled = true,
      filetypes = { 'typst' },
    },
    html = {
      enabled = false,
    },
    css = {
      enabled = false,
    },
  },
  max_width = nil,
  max_height = nil,
  max_width_window_percentage = nil,
  max_height_window_percentage = 50,
  scale_factor = 1.0,
  kitty_direct_chunk_size = 4096, -- chunk size for direct Kitty graphics protocol transmission
  window_overlap_clear_enabled = false, -- toggles images when windows are overlapped
  window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', 'snacks_notif', 'scrollview', 'scrollview_sign' },
  editor_only_render_when_focused = false, -- auto show/hide images when the editor gains/looses focus
  tmux_show_only_in_active_window = false, -- auto show/hide images in the correct Tmux window (needs visual-activity off)
  hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' }, -- render image files as images when opened
}
