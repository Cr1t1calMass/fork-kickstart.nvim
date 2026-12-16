local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-tree/nvim-web-devicons',
  gh 'nvim-mini/mini.icons',
  gh 'goolord/alpha-nvim',
}

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'
dashboard.section.header.val = {
  [[                          :.....::               ]],
  [[                      .//......:.\\\\            ]],
  [[                     `/.:::::.:...:``            ]],
  [[                     ``*===--:.....``            ]],
  [[                     `\-==-:-:...:.```           ]],
  [[                      \\+*----....:```           ]],
  [[                      ``*/.--:.....:``           ]],
  [[                   ...//-\\:-::....:``           ]],
  [[                 .//...-`@\-:::....-\`           ]],
  [[                //.=...-\.==*=-:...:`\\          ]],
  [[               `/=`/   %*:+====-:...`\``         ]],
  [[               ``=\\//..=======---..````         ]],
  [[               ``=-===+===::=====-:::```         ]],
  [[               ``=-=--======-====:.:-```         ]],
  [[               ``=-:.-==--#=+...=-.-:+``         ]],
  [[               ``==-:=----=*/......:-+``         ]],
  [[                 \\=-----.*--..../.\\:```        ]],
  [[                 ``----=+%=+.%*.//@\\\/``        ]],
  [[               ////--=*-=+*%++//   \\./          ]],
  [[              //.....\..`*%=//       ./          ]],
  [[             //.+...\...\\.*/                    ]],
  [[            //`========\ :.\\\                   ]],
  [[           //++=========+.\-\\`                  ]],
  [[           //============+\\:`\                  ]],
  [[          ``============= `#\==\\                ]],
  [[          /`=========---==*//==\#                ]],
  [[          `/====---------=./--=+*                ]],
  [[         ``=-------::::-=./::--=`                ]],
  [[         ``=---::::::-=...:::--=`                ]],
  [[         ``=--:::::::-=:..:::::-\\               ]],
  [[          +=-:::::=::--=:-::-::-=*               ]],
}
dashboard.section.buttons.val = {
  dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
  dashboard.button("f", "  Find file", ":Telescope find_files <CR>"),
  dashboard.button("w", "  Find word", ":Telescope live_grep <CR>"),
  dashboard.button("h", "  MRU files", ":Telescope oldfiles <CR>"),
  dashboard.button("q", "󰩈  Quit NVIM", ":qa<CR>"),
}

alpha.setup(dashboard.config)
