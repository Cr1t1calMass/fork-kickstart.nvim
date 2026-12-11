-- debug.lua

vim.pack.add {
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/jay-babu/mason-nvim-dap.nvim',
  'https://github.com/leoluz/nvim-dap-go',
  "https://github.com/mfussenegger/nvim-dap-python",
}

-- adding dap paython

local dap = require "dap"

require("mason-nvim-dap").setup {
  automatic_installation = true,
  handlers = {},
  ensure_installed = {
    "python",
  },
}

-- here is a manual setup for python that does not reqquire mfusseneger/nvim-dap-python
--[[
dap.adapters.debugpy = {
type = 'executable',
command = vim.fn.exepath 'python3',
args = { '-m', 'debugpy.adapter' },
}

dap.configurations.python = {
{
  type = 'debugpy',
  request = 'launch',
  name = 'Launch file',
  program = '${file}',
  pythonPath = function() return vim.fn.exepath 'python3' end,
},
}
]]

-- easier version with plugin
require('dap-python').setup()

-- this is the gdb debugger setup that uses systemwide gdb instead of Mason debugger like (codelldb)
dap.adapters.gdb = {
type = 'executable',
command = 'gdb',
args = { '--interpreter=dap', '--eval-command', 'set print pretty on' },
}

dap.configurations.c = {
  {
    name = 'Launch',
    type = 'gdb',
    request = 'launch',
    program = function() return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file') end,
    args = {}, -- provide arguments if needed
    cwd = '${workspaceFolder}',
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = 'Select and attach to process',
    type = 'gdb',
    request = 'attach',
    program = function() return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file') end,
    pid = function()
      local name = vim.fn.input 'Executable name (filter): '
      return require('dap.utils').pick_process { filter = name }
    end,
    cwd = '${workspaceFolder}',
  },
  {
    name = 'Attach to gdbserver :1234',
    type = 'gdb',
    request = 'attach',
    target = 'localhost:1234',
    program = function() return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file') end,
    cwd = '${workspaceFolder}',
  },
}

-- this configuration for c can be reused for c++ and rust like this:
-- dap.configurations.cpp = dap.configurations.c
-- dap.configurations.rust = dap.configurations.c
