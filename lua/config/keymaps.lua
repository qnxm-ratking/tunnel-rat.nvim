-- lua/config/keymaps.lua
--
-- All custom keymaps live here. Keymaps tightly coupled to a plugin's
-- setup() call (e.g. gitsigns on_attach, telescope config, harpoon config)
-- remain in their plugin spec.

local map = vim.keymap.set

-- ─────────────────────────────────────────────────────────────────────────────
-- General
-- ─────────────────────────────────────────────────────────────────────────────

-- Clear search highlights on <Esc> in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Write buffer
map('n', '<leader>w', '<cmd>write<CR>', { desc = '[W]rite buffer' })

-- Close buffer without closing the window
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

-- Exit terminal mode
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Splits & windows
-- ─────────────────────────────────────────────────────────────────────────────

-- Window navigation
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Open splits
map('n', '<leader>|', '<cmd>vsplit<CR>', { desc = 'Vertical split' })
map('n', '<leader>-', '<cmd>split<CR>', { desc = 'Horizontal split' })

-- Resize splits with arrow keys
map('n', '<C-Up>', '<cmd>resize +2<CR>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<CR>', { desc = 'Decrease window height' })
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>', { desc = 'Increase window width' })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })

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

-- System clipboard shortcuts
map({ 'n', 'v' }, '<leader>y', '"+y', { desc = 'Yank to system clipboard' })
map('n', '<leader>Y', '"+Y', { desc = 'Yank line to system clipboard' })
map({ 'n', 'v' }, '<leader>d', '"_d', { desc = 'Delete without yank' })

-- ─────────────────────────────────────────────────────────────────────────────
-- Diagnostics
-- ─────────────────────────────────────────────────────────────────────────────

map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('n', 'gl', vim.diagnostic.open_float, { desc = 'Open diagnostic float' })

local diagnostics_visible = true
map('n', '<leader>td', function()
  diagnostics_visible = not diagnostics_visible
  vim.diagnostic.enable(diagnostics_visible)
end, { desc = '[T]oggle [D]iagnostics' })
