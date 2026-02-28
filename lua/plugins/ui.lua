-- lua/plugins/ui.lua
--
-- Visual / UI plugins:
--   petrolnoir   — colorscheme
--   lualine      — statusline
--   startup.nvim — dashboard / start screen

return {

  -- ───────────────────────────────────────────────────────────────────────────
  -- Colorscheme
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'connormxfadden/petrolnoir.nvim',
    priority = 1000, -- must load before all other UI plugins
    lazy = false,
    config = function() vim.cmd.colorscheme 'petrolnoir' end,
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- Statusline
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    opts = {
      options = {
        icons_enabled = true,
        theme = 'iceberg_dark',
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        globalstatus = true, -- single statusline across all splits
        disabled_filetypes = {
          statusline = { 'neo-tree', 'dashboard' },
        },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        -- Show relative path instead of just filename for better context
        -- in a monorepo where many files share the same name.
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {},
      },
      extensions = { 'neo-tree', 'lazy', 'mason', 'quickfix' },
    },
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- Start screen
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    opts = {
      dashboard = {
        enabled = true,
        sections = {
          { section = 'header' },
          { section = 'keys', gap = 1, padding = 1 },
          { section = 'startup' },
        },
        preset = {
          header = [[                                                                
                                         __                                 
                                      __/  \                                
                                     /  \-./                                
                                     \_   66\_                              
                                       \  ____)o                            
                                        )_(_________                        
                               .-.     /|  W I L L  |                      
                            (_/   \   / |  W O R K  ()                      
                                   |  \ \   F O R   |                       
                                    \  \_)C A C H E |                       
                                     '-'/ """""""`                          
                                       / / \ \/^)                           
                                      (  \  \  /                           
                                       \__)  "`  so.ratty                   
                                                                          
                                                                          
            ███▓██╗  ████▓╗ ███▓███▓╗    ███▓███▓╗███▓██╗  ████▓╗ ████▓█╗ 
            ██╔══██╗██╔══██╗╚══██╔══╝    ╚══██╔══╝██╔══██╗██╔══██╗██╔══██╗
            ██████╔╝███████║   ██║          ██║   ██████╔╝███████║██████╔╝
            ██╔══██╗██╔══██║   ██║          ██║   ██╔══██╗██╔══██║██╔═══╝ 
            ██║  ██║██║  ██║   ██║          ██║   ██║  ██║██║  ██║██║     
            ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     
	    ]],
          keys = {
            { icon = ' ', key = 'sf', desc = 'Find File', action = '<cmd>Telescope find_files<CR>' },
            { icon = '󰍉 ', key = 'sg', desc = 'Find Word', action = '<cmd>Telescope live_grep<CR>' },
            { icon = ' ', key = 's.', desc = 'Recent Files', action = '<cmd>Telescope oldfiles<CR>' },
            { icon = ' ', key = 'e', desc = 'New File', action = '<cmd>ene <BAR> startinsert<CR>' },
            { icon = ' ', key = 'q', desc = 'Quit', action = '<cmd>qa<CR>' },
          },
        },
      },
      notifier = { enabled = true },
      words = { enabled = true },
      indent = { enabled = true },
    },
  },
}
