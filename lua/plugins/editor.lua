-- lua/plugins/editor.lua
--
-- General editing quality-of-life plugins.

return {

  -- Detect indentation automatically
  { 'NMAC427/guess-indent.nvim', opts = {} },

  -- Show pending keybinds
  {
    'folke/which-key.nvim',
    event = 'VimEnter',
    opts = {
      delay = 0,
      icons = { mappings = vim.g.have_nerd_font },
      spec = {
        { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      },
    },
  },

  -- Highlight TODO, NOTE, etc. in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  -- mini.nvim modules (textobjects + surround)
  {
    'nvim-mini/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
    end,
  },

  -- Autopairs — auto-close brackets, quotes, etc.
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {
      check_ts = true,
      ts_config = {
        lua = { 'string' },
        python = { 'string' },
      },
      fast_wrap = { map = '<M-e>' },
    },
  },

  -- Auto-close/rename HTML/JSX tags
  {
    'windwp/nvim-ts-autotag',
    event = { 'BufReadPre', 'BufNewFile' },
    ft = { 'html', 'xml', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'tsx', 'jsx', 'svelte', 'vue' },
    opts = {
      enable_close = true,
      enable_rename = true,
      enable_close_on_slash = true,
    },
    config = function(_, opts)
      require('nvim-ts-autotag').setup {
        opts = opts,
        per_filetype = {
          ['html'] = { enable_close = false },
        },
      }
    end,
  },
}
