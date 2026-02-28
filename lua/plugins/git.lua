-- lua/plugins/git.lua
--
-- Git tooling:
--   gitsigns  — gutter signs, hunk actions, inline blame
--   git.nvim  — :Git browse / :Git blame / :Git diff (thin wrapper)
--
-- NOTE: gitsigns on_attach keymaps are defined here because they are
-- buffer-local and depend on the gitsigns API being available. All
-- non-buffer-local git keymaps live in lua/config/keymaps.lua.

return {

  -- ───────────────────────────────────────────────────────────────────────────
  -- Gitsigns
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '▎' },
        change = { text = '▎' },
        delete = { text = '' },
        topdelete = { text = '' },
        changedelete = { text = '▎' },
        untracked = { text = '▎' },
      },
      current_line_blame_opts = {
        delay = 300,
      },
      on_attach = function(bufnr)
        local gs = require 'gitsigns'

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation — respects vim diff mode
        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gs.nav_hunk 'next'
          end
        end, { desc = 'Next git [c]hange' })

        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gs.nav_hunk 'prev'
          end
        end, { desc = 'Prev git [c]hange' })

        -- Hunk actions (visual)
        map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'Git [s]tage hunk' })
        map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'Git [r]eset hunk' })

        -- Hunk actions (normal)
        map('n', '<leader>hs', gs.stage_hunk, { desc = 'Git [s]tage hunk' })
        map('n', '<leader>hr', gs.reset_hunk, { desc = 'Git [r]eset hunk' })
        map('n', '<leader>hS', gs.stage_buffer, { desc = 'Git [S]tage buffer' })
        map('n', '<leader>hu', gs.undo_stage_hunk, { desc = 'Git [u]ndo stage hunk' })
        map('n', '<leader>hR', gs.reset_buffer, { desc = 'Git [R]eset buffer' })
        map('n', '<leader>hp', gs.preview_hunk, { desc = 'Git [p]review hunk' })
        map('n', '<leader>hb', gs.blame_line, { desc = 'Git [b]lame line' })
        map('n', '<leader>hd', gs.diffthis, { desc = 'Git [d]iff against index' })
        map('n', '<leader>hD', function() gs.diffthis '@' end, { desc = 'Git [D]iff against last commit' })

        -- Toggles
        map('n', '<leader>tb', gs.toggle_current_line_blame, { desc = '[T]oggle inline [b]lame' })
        map('n', '<leader>tD', gs.preview_hunk_inline, { desc = '[T]oggle [D]eleted preview' })
      end,
    },
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- git.nvim
  -- Adds :Git browse (open in GitHub/ADO), :Git blame, :Git diff.
  -- Lightweight complement to gitsigns. Remove if you switch to neogit/lazygit.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'dinhhuy258/git.nvim',
    event = 'BufReadPre',
    opts = {
      default_mappings = false, -- we define our own below
    },
    keys = {
      { '<leader>gb', '<cmd>Git blame<CR>', desc = 'Git [b]lame (panel)' },
      { '<leader>gd', '<cmd>Git diff<CR>', desc = 'Git [d]iff' },
      { '<leader>go', '<cmd>Git browse<CR>', desc = 'Git [o]pen in browser' },
    },
  },
}
