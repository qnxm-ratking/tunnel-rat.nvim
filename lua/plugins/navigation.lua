-- lua/plugins/navigation.lua
--
-- File navigation and buffer management:
--   neo-tree   — file explorer sidebar
--   harpoon    — fast file bookmarking and switching
--
-- Keymaps for both plugins live in lua/config/keymaps.lua.
-- Only plugin-bootstrap keys are defined here via the `keys` spec
-- so lazy.nvim can handle deferred loading correctly.

return {

  -- ───────────────────────────────────────────────────────────────────────────
  -- Neo-tree
  -- Replaces the duplicate definitions that were split across:
  --   custom/init.lua  (branch v3.x, config function, hide_dotfiles = false)
  --   neo-tree.lua     (version *, opts table, close_window mapping)
  -- This consolidates both into one spec.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'nvim-neo-tree/neo-tree.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons',
      'MunifTanjim/nui.nvim',
    },
    lazy = false,
    keys = {
      { '\\', '<cmd>Neotree reveal<CR>', desc = 'Neo-tree: Reveal file', silent = true },
      { '<leader>fe', '<cmd>Neotree toggle<CR>', desc = 'Neo-tree: Toggle [F]ile [E]xplorer' },
      { '<leader>fg', '<cmd>Neotree git_status<CR>', desc = 'Neo-tree: [F]ile [G]it status' },
    },
    opts = {
      filesystem = {
        -- Show dotfiles and hidden items rather than hiding them.
        -- Toggle on/off at runtime with 'H' inside neo-tree.
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
        follow_current_file = {
          enabled = true, -- Move tree focus to the active buffer's file
          leave_dirs_open = false,
        },
        use_libuv_file_watcher = true, -- Picks up external filesystem changes automatically
      },
      window = {
        width = 35,
        mappings = {
          ['\\'] = 'close_window', -- same key closes the panel
          ['<space>'] = 'none', -- disable space (conflicts with <leader>)
        },
      },
      default_component_configs = {
        indent = {
          with_expanders = true,
          expander_collapsed = '',
          expander_expanded = '',
        },
        git_status = {
          symbols = {
            added = '',
            modified = '',
            deleted = '✖',
            renamed = '󰁕',
            untracked = '',
            ignored = '',
            unstaged = '󰄱',
            staged = '',
            conflict = '',
          },
        },
      },
    },
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- Harpoon 2
  -- Bookmark files and jump between them instantly.
  -- The `keys` entries here exist solely so lazy.nvim knows which keys to
  -- trigger the load — the actual handler calls are in keymaps.lua.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      '<leader>a',
      '<C-e>',
      '<C-s>',
      -- <C-a> intentionally omitted — conflicts with select-all in keymaps.lua.
      -- Use slot-number navigation (<leader>1-4) or the quick menu instead.
      '<leader>1',
      '<leader>2',
      '<leader>3',
      '<leader>4',
    },
    config = function()
      local harpoon = require 'harpoon'
      local map = vim.keymap.set

      harpoon.setup {
        settings = {
          save_on_toggle = true, -- persist list when closing the quick menu
          sync_on_ui_close = true,
        },
      }

      -- Quick menu
      map('n', '<C-e>', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'Harpoon: Toggle menu' })

      -- Add current file
      map('n', '<leader>a', function() harpoon:list():add() end, { desc = 'Harpoon: [A]dd file' })

      -- Next / prev (C-s kept from your original config)
      map('n', '<C-s>', function() harpoon:list():next() end, { desc = 'Harpoon: Next file' })

      -- Direct slot access
      for i = 1, 4 do
        map('n', '<leader>' .. i, function() harpoon:list():select(i) end, { desc = 'Harpoon: Go to file ' .. i })
      end
    end,
  },
}
