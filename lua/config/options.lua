-- lua/config/options.lua
--
-- Vim options that aren't set by kickstart or that override its defaults.
--
-- Kickstart already sets many sensible defaults. Check init.lua before adding
-- anything here to avoid redundancy. Kickstart covers:
--   number, relativenumber, mouse, clipboard (unnamedplus), breakindent,
--   undofile, ignorecase, smartcase, signcolumn, updatetime, timeoutlen,
--   splitright, splitbelow, list + listchars, scrolloff, hlsearch, inccommand

local opt = vim.opt

-- ─────────────────────────────────────────────────────────────────────────────
-- Indentation
-- ─────────────────────────────────────────────────────────────────────────────

opt.tabstop = 2 -- Visual width of a tab character
opt.softtabstop = 2 -- How many spaces <Tab>/<BS> insert/delete
opt.shiftwidth = 2 -- Width used by >> and autoindent
opt.expandtab = true -- Insert spaces instead of tab characters
opt.smartindent = true -- Context-aware autoindenting

-- ─────────────────────────────────────────────────────────────────────────────
-- Appearance
-- ─────────────────────────────────────────────────────────────────────────────

opt.termguicolors = true -- 24-bit colour (required by petrolnoir + lualine)
opt.cursorline = false -- Highlight the current line
opt.colorcolumn = '100' -- Soft ruler at 100 chars (suits TS/Python conventions)
opt.wrap = false -- Don't wrap long lines
opt.showmode = false -- Mode is shown in lualine; don't double-display it
opt.pumheight = 10 -- Max items in completion popup

-- ─────────────────────────────────────────────────────────────────────────────
-- Files
-- ─────────────────────────────────────────────────────────────────────────────

opt.swapfile = false -- Swapfiles are noisy; undofile (set by kickstart) is enough
opt.undolevels = 10000 -- Generous undo history

-- ─────────────────────────────────────────────────────────────────────────────
-- Search
-- ─────────────────────────────────────────────────────────────────────────────

-- kickstart already sets ignorecase + smartcase + hlsearch.
-- grepprg: use ripgrep if available, which is required by telescope live_grep anyway.
if vim.fn.executable 'rg' == 1 then
  opt.grepprg = 'rg --vimgrep --smart-case'
  opt.grepformat = '%f:%l:%c:%m'
end

-- ─────────────────────────────────────────────────────────────────────────────
-- Splits & windows
-- ─────────────────────────────────────────────────────────────────────────────

-- kickstart already sets splitright + splitbelow.
opt.winminwidth = 5 -- Minimum width for any window

-- ─────────────────────────────────────────────────────────────────────────────
-- Completion
-- ─────────────────────────────────────────────────────────────────────────────

opt.completeopt = { 'menuone', 'noselect', 'noinsert' }

-- ─────────────────────────────────────────────────────────────────────────────
-- Folding (using Treesitter-based folds)
-- ─────────────────────────────────────────────────────────────────────────────

opt.foldmethod = 'expr'
opt.foldexpr = 'nvim_treesitter#foldexpr()'
opt.foldlevel = 99 -- Start with everything unfolded
opt.foldlevelstart = 99

-- ─────────────────────────────────────────────────────────────────────────────
-- Diff
-- ─────────────────────────────────────────────────────────────────────────────

opt.diffopt:append 'linematch:60' -- Better diff alignment for similar lines

-- ─────────────────────────────────────────────────────────────────────────────
-- Filetype-specific overrides
-- ─────────────────────────────────────────────────────────────────────────────

-- Python uses 4-space indent per PEP 8
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'python' },
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
    vim.bo.shiftwidth = 4
  end,
})

-- Git commit messages: wrap at 72 chars (conventional commit standard)
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'gitcommit' },
  callback = function()
    vim.opt_local.colorcolumn = '72'
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- Markdown: wrap for readability
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'markdown' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
    vim.opt_local.colorcolumn = ''
  end,
})

-- ─────────────────────────────────────────────────────────────────────────────
-- Auto-commands
-- ─────────────────────────────────────────────────────────────────────────────

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight yanked text',
  callback = function() vim.highlight.on_yank { timeout = 200 } end,
})

-- Return to last cursor position when reopening a file
vim.api.nvim_create_autocmd('BufReadPost', {
  desc = 'Restore cursor position',
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
  end,
})

-- Remove trailing whitespace on save (excludes markdown where trailing spaces are meaningful)
vim.api.nvim_create_autocmd('BufWritePre', {
  desc = 'Remove trailing whitespace',
  pattern = { '*' },
  callback = function()
    if vim.bo.filetype ~= 'markdown' then
      local view = vim.fn.winsaveview()
      vim.cmd [[%s/\s\+$//e]]
      vim.fn.winrestview(view)
    end
  end,
})
