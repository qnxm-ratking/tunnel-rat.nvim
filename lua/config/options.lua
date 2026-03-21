-- lua/config/options.lua
--
-- All Vim options, autocmds for options, and diagnostic configuration.

local opt = vim.opt

-- ─────────────────────────────────────────────────────────────────────────────
-- General
-- ─────────────────────────────────────────────────────────────────────────────

opt.number = true
opt.relativenumber = true
opt.mouse = 'a'
opt.showmode = false
opt.confirm = true

-- Sync clipboard between OS and Neovim (scheduled to avoid slowing startup)
vim.schedule(function() opt.clipboard = 'unnamedplus' end)

-- ─────────────────────────────────────────────────────────────────────────────
-- Indentation
-- ─────────────────────────────────────────────────────────────────────────────

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.breakindent = true

-- ─────────────────────────────────────────────────────────────────────────────
-- Appearance
-- ─────────────────────────────────────────────────────────────────────────────

opt.termguicolors = true
opt.cursorline = false
opt.colorcolumn = '100'
opt.wrap = false
opt.pumheight = 10
opt.signcolumn = 'yes'

-- Whitespace characters
opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type
opt.inccommand = 'split'

-- Minimal number of screen lines to keep above and below the cursor
opt.scrolloff = 10

-- ─────────────────────────────────────────────────────────────────────────────
-- Files
-- ─────────────────────────────────────────────────────────────────────────────

opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000

-- ─────────────────────────────────────────────────────────────────────────────
-- Search
-- ─────────────────────────────────────────────────────────────────────────────

opt.ignorecase = true
opt.smartcase = true

-- Use ripgrep if available
if vim.fn.executable 'rg' == 1 then
  opt.grepprg = 'rg --vimgrep --smart-case'
  opt.grepformat = '%f:%l:%c:%m'
end

-- ─────────────────────────────────────────────────────────────────────────────
-- Timing
-- ─────────────────────────────────────────────────────────────────────────────

opt.updatetime = 250
opt.timeoutlen = 300

-- ─────────────────────────────────────────────────────────────────────────────
-- Splits & windows
-- ─────────────────────────────────────────────────────────────────────────────

opt.splitright = true
opt.splitbelow = true
opt.winminwidth = 5

-- ─────────────────────────────────────────────────────────────────────────────
-- Completion
-- ─────────────────────────────────────────────────────────────────────────────

opt.completeopt = { 'menuone', 'noselect', 'noinsert' }

-- ─────────────────────────────────────────────────────────────────────────────
-- Folding (Treesitter-based)
-- ─────────────────────────────────────────────────────────────────────────────

opt.foldmethod = 'expr'
opt.foldexpr = 'nvim_treesitter#foldexpr()'
opt.foldlevel = 99
opt.foldlevelstart = 99

-- ─────────────────────────────────────────────────────────────────────────────
-- Diff
-- ─────────────────────────────────────────────────────────────────────────────

opt.diffopt:append 'linematch:60'

-- ─────────────────────────────────────────────────────────────────────────────
-- Diagnostics
-- ─────────────────────────────────────────────────────────────────────────────

vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = vim.diagnostic.severity.ERROR },
  virtual_text = true,
  virtual_lines = false,
  jump = { float = true },
}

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

-- Git commit messages: wrap at 72 chars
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
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank { timeout = 200 } end,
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

-- Remove trailing whitespace on save (excludes markdown)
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
