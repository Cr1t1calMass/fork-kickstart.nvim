local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-tree/nvim-web-devicons',
  gh 'nvim-mini/mini.icons',
  gh 'goolord/alpha-nvim',
}

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'
dashboard.section.header.val = {
[[                           ▏▍▋▊▊▊▊▊▋▍               ]],
[[                        ▏▋▊▊▊▊▊▊▊▊▊▊▋▏              ]],
[[                       ▋▊▋▋▋▋▊▊▊▊▊▊▊▊▌              ]],
[[                      ▏▊▍▌▌▌▌▋▊▊▋▊▊▊▊▋▏             ]],
[[                       ▋▍▌▌▋▋▊▊▊▋▊▊▊▊▋▎             ]],
[[                       ▏▌▌▌▋▋▋▋▊▊▊▊▊▊▋▎             ]],
[[                         ▍▍▋▋▌▋▊▊▊▊▊▋▋▍             ]],
[[                      ▏▏▎▎▌▋▋▋▋▊▊▊▊▊▊▋▍             ]],
[[                   ▏▎▌▋▌▎  ▍▋▋▋▊▊▊▊▊▊▋▌▏            ]],
[[                 ▎▍▌▌▌▌▌▋▌▌▍▍▍▍▌▋▊▊▊▊▋▌▎            ]],
[[                ▍▌▌▍▎▏ ▎▎▌▌▍▍▌▌▌▌▋▊▊▊▊▋▍▏           ]],
[[                ▍▌▌ ▏▍▋▋▋▌▌▌▌▌▌▌▌▌▋▊▊▊▊▍▎           ]],
[[                ▍▌▌▍▍▍▍▍▌▌▌▋▋▌▌▌▌▌▌▋▊▊▊▌▎           ]],
[[                ▍▌▌▋▋▌▌▌▌▌▌▌▌▌▌▌▍▌▋▊▊▊▋▍▍           ]],
[[                ▍▌▌▋▊▊▋▌▌▌▌▌▌▍▍▌▌▌▋▊▊▊▋▍▍▏          ]],
[[                ▎▌▌▌▋▋▌▌▋▋▋▌▍▋▋▋▋▋▊▊▊▊▋▍▍▏          ]],
[[                ▏▌▌▌▋▋▌▋▋▌▍▍▋▋▋▋▌▌▌▍▍▋▋▌▍▏          ]],
[[                 ▍▌▋▋▋▋▌▌▎▍▍▍▎▎▎▍▎▏  ▌▋▌▎           ]],
[[                ▏▍▌▋▋▌▌▍▍▌▍▎▏▎▍▎▏    ▎▍▍▎           ]],
[[               ▍▌▋▋▋▋▋▋▋▌▍▎▏▍▍▎▏      ▎▎▏           ]],
[[              ▌▊▋▋▋▋▊▊▊▊▊▌▎▏▍▏                      ]],
[[             ▎▍▍▌▌▌▌▌▌▌▌▋▊▊▌▍▏                      ]],
[[            ▏▍▍▌▌▌▌▌▌▌▌▌▌▍▍▋▋▌▏                     ]],
[[           ▏▎▍▌▌▌▌▌▌▌▌▌▌▌▌▎▏▍▋▌▏                    ]],
[[           ▎▌▌▌▌▌▌▌▌▌▌▌▌▌▌▍▎▏▋▌▍▎▏                  ]],
[[          ▏▍▌▌▌▌▌▌▌▌▌▌▌▌▌▌▌▎▏▋▌▌▍▎▏                 ]],
[[          ▎▌▌▌▌▌▌▌▌▌▌▋▋▋▋▌▌▎▍▋▋▌▌▎▏▏                ]],
[[          ▍▌▌▌▌▋▋▋▋▋▋▋▋▋▋▌▍▍▋▋▋▋▌▍▎▏                ]],
[[         ▏▍▌▌▋▋▋▋▋▋▋▋▋▋▋▋▋▋▊▋▋▋▋▌▍▎▏                ]],
[[         ▏▍▌▋▋▋▋▋▋▊▊▋▋▌▌▊▊▊▊▊▋▋▋▌▍▎▏                ]],
[[          ▍▌▋▋▋▋▋▊▊▋▋▋▌▌▋▊▊▊▋▋▋▋▋▌▍▎                ]],
[[          ▍▌▋▋▋▋▋▋▋▋▋▋▌▏▍▋▋▋▋▋▋▋▋▌▍▎▏               ]],
}

local fortune = vim.fn.system("hello"):gsub("%s+$", "")

vim.api.nvim_set_hl(0, "FortuneHighlight", {
  fg = "#9d7cd8",
  italic = true,
  bold = true,
})

dashboard.section.buttons.val = {
  {
    type = "text",
    val = { "„ " .. fortune .. " ”" },
    opts = {
      position = "center",
      hl = "FortuneHighlight",
    },
  },

  dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
  dashboard.button("f", "  Find file", ":Telescope find_files <CR>"),
  dashboard.button("w", "  Find word", ":Telescope live_grep <CR>"),
  dashboard.button("r", "  MRU files", ":Telescope oldfiles <CR>"),
  dashboard.button("q", "󰩈  Quit NVIM", ":qa<CR>"),
}

alpha.setup(dashboard.config)
