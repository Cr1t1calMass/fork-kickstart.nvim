-- debug.lua

vim.pack.add {
  'https://github.com/mfussenegger/nvim-dap-python',
}

-- adding dap paython
local dap = require 'dap'
local dap_python = require 'dap-python'
local mason_python = vim.fn.stdpath 'data' .. '/mason/packages/debugpy/venv/bin/python'

-- autodetect project specific venv or fallback to mason venv
local function resolve_python()
  local cwd = vim.fn.getcwd()
  for _, dir in ipairs { '.venv', 'venv', 'env', '.env' } do
    local canditate = cwd .. '/' .. dir .. '/bin/python'
    if vim.fn.executable(canditate) == 1 then return canditate end
  end
  return mason_python
end

dap_python.setup(mason_python)
dap_python.resolve_python = resolve_python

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
