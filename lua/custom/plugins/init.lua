-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  {
    'connormxfadden/petrolnoir.nvim',
    priority = 1000, -- load before other UI plugins
    config = function() vim.cmd.colorscheme 'petrolnoir' end,
  },
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'MunifTanjim/nui.nvim',
      'nvim-tree/nvim-web-devicons', -- optional, but recommended
    },
    config = function()
      require('neo-tree').setup {
        filesystem = {
          filtered_items = {
            visible = true,
            hide_dotfiles = false,
          },
        },
      }
    end,
    lazy = false, -- neo-tree will lazily load itself
  },
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons', opt = true },
    config = function()
      require('lualine').setup {
        options = {
          icons_enabled = true,
          theme = 'iceberg_dark',
          component_separators = { left = '', right = '' },
          section_separators = { left = '', right = '' },
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
          ignore_focus = {},
          always_divide_middle = true,
          globalstatus = false,
          refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
          },
        },
        sections = {
          lualine_a = { 'mode' },
          lualine_b = { 'branch', 'diff', 'diagnostics' },
          lualine_c = { 'filename' },
          lualine_x = { 'encoding', 'fileformat', 'filetype' },
          lualine_y = { 'progress' },
          lualine_z = { 'location' },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { 'filename' },
          lualine_x = { 'location' },
          lualine_y = {},
          lualine_z = {},
        },
        tabline = {},
        winbar = {},
        inactive_winbar = {},
        extensions = {},
      }
    end,
  },
  {
    'dinhhuy258/git.nvim',
    config = function() require('git').setup() end,
  },
  {
    'windwp/nvim-ts-autotag',
    config = function()
      require('nvim-ts-autotag').setup {
        opts = {
          -- Defaults
          enable_close = true, -- Auto close tags
          enable_rename = true, -- Auto rename pairs of tags
          enable_close_on_slash = true, -- Auto close on trailing </
        },
        -- Also override individual filetype configs, these take priority.
        -- Empty by default, useful if one of the "opts" global settings
        -- doesn't work well in a specific filetype
        per_filetype = {
          ['html'] = {
            enable_close = false,
          },
        },
      }
    end,
  },
  {
    'dinhhuy258/git.nvim',
    config = function() require('git').setup() end,
  },
  {
    'windwp/nvim-ts-autotag',
    config = function()
      require('nvim-ts-autotag').setup {
        opts = {
          -- Defaults
          enable_close = true, -- Auto close tags
          enable_rename = true, -- Auto rename pairs of tags
          enable_close_on_slash = true, -- Auto close on trailing </
        },
        -- Also override individual filetype configs, these take priority.
        -- Empty by default, useful if one of the "opts" global settings
        -- doesn't work well in a specific filetype
        per_filetype = {
          ['html'] = {
            enable_close = false,
          },
        },
      }
    end,
  },
  {

    'ThePrimeagen/harpoon',

    branch = 'harpoon2',

    dependencies = { 'nvim-lua/plenary.nvim' },

    config = function()
      local harpoon = require 'harpoon'

      harpoon.setup()

      vim.keymap.set('n', '<leader>a', function() harpoon:list():add() end)

      vim.keymap.set('n', '<C-e>', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

      vim.keymap.set('n', '<C-a>', function() harpoon:list():prev() end)

      vim.keymap.set('n', '<C-s>', function() harpoon:list():next() end)
    end,
  },
  {
    'startup-nvim/startup.nvim',
    dependencies = {
      'nvim-telescope/telescope.nvim',
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-file-browser.nvim',
    },
    config = function()
      require('startup').setup {
        -- every line should be same width without escaped \
        header = {
          type = 'text',
          oldfiles_directory = false,
          align = 'center',
          fold_section = false,
          title = 'Header',
          margin = 5,
          content = {
            [[                                                                ]],
            [[                             __                                 ]],
            [[                          __/  \                                ]],
            [[                         /  \-./                                ]],
            [[                         \_   66\_                              ]],
            [[                           \  ____)o                            ]],
            [[                            )_(_________                        ]],
            [[                   .-.     /|  W I L L  |                       ]],
            [[                (_/   \   / |  W O R K  ()                      ]],
            [[                       |  \ \   F O R   |                       ]],
            [[                        \  \_)C A C H E |                       ]],
            [[                         '-'/ """""""`                          ]],
            [[                           / / \ \/^)                           ]],
            [[                          (  \  \  /                            ]],
            [[                           \__)  "`  so.ratty                   ]],
            '                                                              ',
            '                                                              ',
            '███▓██╗  ████▓╗ ███▓███▓╗    ███▓███▓╗███▓██╗  ████▓╗ ████▓█╗ ',
            '██╔══██╗██╔══██╗╚══██╔══╝    ╚══██╔══╝██╔══██╗██╔══██╗██╔══██╗',
            '██████╔╝███████║   ██║          ██║   ██████╔╝███████║██████╔╝',
            '██╔══██╗██╔══██║   ██║          ██║   ██╔══██╗██╔══██║██╔═══╝ ',
            '██║  ██║██║  ██║   ██║          ██║   ██║  ██║██║  ██║██║     ',
            '╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ',
          },
          highlight = 'Statement',
          default_color = 'purple',
          oldfiles_amount = 0,
        },
        -- name which will be displayed and command
        body = {
          type = 'mapping',
          oldfiles_directory = false,
          align = 'center',
          fold_section = false,
          title = 'Basic Commands',
          margin = 5,
          content = {
            { ' Find File', 'Telescope find_files', '<leader>ff' },
            { '󰍉 Find Word', 'Telescope live_grep', '<leader>lg' },
            { ' Recent Files', 'Telescope oldfiles', '<leader>of' },
            { ' File Browser', 'Telescope file_browser', '<leader>fb' },
            { ' Colorschemes', 'Telescope colorscheme', '<leader>cs' },
            { ' New File', "lua require'startup'.new_file()", '<leader>nf' },
          },
          highlight = 'String',
          default_color = '',
          oldfiles_amount = 0,
        },
        footer = {
          type = 'text',
          oldfiles_directory = false,
          align = 'center',
          fold_section = false,
          title = 'Footer',
          margin = 5,
          content = { 'startup.nvim' },
          highlight = 'Number',
          default_color = '',
          oldfiles_amount = 0,
        },
        options = {
          mapping_keys = true,
          cursor_column = 0.5,
          empty_lines_between_mappings = true,
          disable_statuslines = true,
          paddings = { 1, 3, 3, 0 },
        },
        mappings = {
          execute_command = '<CR>',
          open_file = 'o',
          open_file_split = '<c-o>',
          open_section = '<TAB>',
          open_help = '?',
        },
        colors = {
          background = '#1f2227',
          folded_section = '#56b6c2',
        },
        parts = { 'header', 'body', 'footer' },
      }
    end,
  },
}
