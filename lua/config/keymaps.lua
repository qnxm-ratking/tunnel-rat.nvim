-- lua/config/keymaps.lua
--
-- All custom keymaps live here. Keymaps that are tightly coupled to a plugin's
-- setup() call (e.g. gitsigns on_attach) remain in their plugin spec. Everything
-- else belongs here.
--
-- Kickstart already defines:
--   <leader>s*        Telescope pickers (sf, sg, sw, sh, sd, sr, s., sn...)
--   <C-h/j/k/l>       Window navigation
--   <leader>rn        LSP rename
--   <leader>ca        LSP code action
--   gd/gr/gI/gD       LSP goto
--   [d / ]d           Prev/next diagnostic
--   <leader>q         Diagnostic quickfix list
--   <leader>th        Toggle inlay hints
--
-- DO NOT redefine those here.

local map = vim.keymap.set

-- ─────────────────────────────────────────────────────────────────────────────
-- General
-- ─────────────────────────────────────────────────────────────────────────────

-- Clear search highlights on <Esc> in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Write buffer
map('n', '<leader>w', '<cmd>write<CR>', { desc = '[W]rite buffer' })

-- Close buffer without closing the window (requires a listed buffer to switch to)
map('n', '<leader>x', '<cmd>bdelete<CR>', { desc = 'Close buffer' })

-- Paste over selection without clobbering the unnamed register
map('v', 'p', '"_dP', { desc = 'Paste without yank' })

-- Move selected lines up/down in visual mode
map('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Keep cursor centred when jumping
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down (centred)' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up (centred)' })
map('n', 'n', 'nzzzv', { desc = 'Next search result (centred)' })
map('n', 'N', 'Nzzzv', { desc = 'Prev search result (centred)' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Splits
-- ─────────────────────────────────────────────────────────────────────────────

-- Open splits (navigation is handled by kickstart via <C-h/j/k/l>)
map('n', '<leader>|', '<cmd>vsplit<CR>', { desc = 'Vertical split' })
map('n', '<leader>-', '<cmd>split<CR>', { desc = 'Horizontal split' })

-- Resize splits with arrow keys
map('n', '<C-Up>', '<cmd>resize +2<CR>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<CR>', { desc = 'Decrease window height' })
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>', { desc = 'Increase window width' })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Harpoon
-- ─────────────────────────────────────────────────────────────────────────────
-- NOTE: These are wrapped in a pcall because harpoon is lazy-loaded.
-- If you ever see "module not found" errors on startup, move these into
-- harpoon's `keys` spec in navigation.lua instead.

vim.api.nvim_create_autocmd('User', {
  pattern = 'LazyLoad',
  callback = function(ev)
    if ev.data ~= 'harpoon' then return end

    local harpoon = require 'harpoon'

    map('n', '<leader>a', function() harpoon:list():add() end, { desc = 'Harpoon: [A]dd file' })
    map('n', '<C-e>', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'Harpoon: Toggle menu' })
    map('n', '<C-a>', function() harpoon:list():prev() end, { desc = 'Harpoon: Prev file' })
    map('n', '<C-s>', function() harpoon:list():next() end, { desc = 'Harpoon: Next file' })

    -- Optional: direct slot navigation
    for i = 1, 4 do
      map('n', '<leader>' .. i, function() harpoon:list():select(i) end, { desc = 'Harpoon: Go to file ' .. i })
    end
  end,
})

-- ─────────────────────────────────────────────────────────────────────────────
-- Neo-tree
-- ─────────────────────────────────────────────────────────────────────────────

map('n', '\\', '<cmd>Neotree reveal<CR>', { desc = 'Neo-tree: Reveal file', silent = true })
map('n', '<leader>fe', '<cmd>Neotree toggle<CR>', { desc = 'Neo-tree: Toggle [F]ile [E]xplorer' })
map('n', '<leader>fg', '<cmd>Neotree git_status<CR>', { desc = 'Neo-tree: [F]ile [G]it status' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Quickfix / Location list
-- ─────────────────────────────────────────────────────────────────────────────

map('n', '<leader>co', '<cmd>copen<CR>', { desc = '[C]quickfix [O]pen' })
map('n', '<leader>cc', '<cmd>cclose<CR>', { desc = '[C]quickfix [C]lose' })
map('n', ']q', '<cmd>cnext<CR>zz', { desc = 'Next quickfix item' })
map('n', '[q', '<cmd>cprev<CR>zz', { desc = 'Prev quickfix item' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Buffers
-- ─────────────────────────────────────────────────────────────────────────────

map('n', '<S-l>', '<cmd>bnext<CR>', { desc = 'Next buffer' })
map('n', '<S-h>', '<cmd>bprevious<CR>', { desc = 'Prev buffer' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Editing utilities
-- ─────────────────────────────────────────────────────────────────────────────

-- Select all
map('n', '<C-a>', 'ggVG', { desc = 'Select all' })

-- System clipboard shortcuts (for use when clipboard=unnamedplus isn't set)
map({ 'n', 'v' }, '<leader>y', '"+y', { desc = 'Yank to system clipboard' })
map('n', '<leader>Y', '"+Y', { desc = 'Yank line to system clipboard' })
map({ 'n', 'v' }, '<leader>d', '"_d', { desc = 'Delete without yank' })

-- ─────────────────────────────────────────────────────────────────────────────
-- LSP extras (supplement kickstart's LSP keymaps)
-- ─────────────────────────────────────────────────────────────────────────────

-- Format buffer — only set if conform.nvim isn't installed.
-- If you add conform.nvim, delete this and let conform handle it.
map('n', '<leader>cf', function() vim.lsp.buf.format { async = true } end, { desc = '[C]ode [F]ormat' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Diagnostics extras
-- ─────────────────────────────────────────────────────────────────────────────

-- Open the floating diagnostic for the current line explicitly
-- (kickstart maps <leader>e to this but it's worth having as a fallback)
map('n', 'gl', vim.diagnostic.open_float, { desc = 'Open diagnostic float' })

-- Toggle diagnostics visibility
local diagnostics_visible = true
map('n', '<leader>td', function()
  diagnostics_visible = not diagnostics_visible
  vim.diagnostic.enable(diagnostics_visible)
end, { desc = '[T]oggle [D]iagnostics' })
