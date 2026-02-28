-- lua/plugins/editor.lua
--
-- General editing quality-of-life plugins:
--   nvim-autopairs     — auto-close brackets, quotes, etc.
--   nvim-ts-autotag    — auto-close and rename HTML/JSX tags
--   indent-blankline   — indentation guides

return {

  -- ───────────────────────────────────────────────────────────────────────────
  -- Autopairs
  -- Pairs up (), [], {}, '', "", `` on insert.
  -- Integrates with nvim-cmp automatically if cmp is present.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {
      check_ts = true, -- use Treesitter to avoid pairing inside strings/comments
      ts_config = {
        lua = { 'string' },
        python = { 'string' },
      },
      fast_wrap = {
        map = '<M-e>', -- Alt+e wraps the next word/expression in a pair
      },
    },
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- Autotag
  -- Automatically closes and renames paired HTML/JSX/TSX tags.
  -- Relies on Treesitter — ensure the relevant parsers are installed.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'windwp/nvim-ts-autotag',
    event = { 'BufReadPre', 'BufNewFile' },
    ft = {
      'html',
      'xml',
      'javascript',
      'javascriptreact',
      'typescript',
      'typescriptreact',
      'tsx',
      'jsx',
      'svelte',
      'vue',
    },
    opts = {
      enable_close = true,
      enable_rename = true,
      enable_close_on_slash = true,
    },
    -- Per-filetype overrides: plain HTML auto-close can be noisy
    -- because many HTML editors handle it themselves.
    config = function(_, opts)
      require('nvim-ts-autotag').setup {
        opts = opts,
        per_filetype = {
          ['html'] = { enable_close = false },
        },
      }
    end,
  },

  -- ───────────────────────────────────────────────────────────────────────────
  -- Indent guides
  -- Draws vertical lines at each indentation level.
  -- ───────────────────────────────────────────────────────────────────────────
  {
    'lukas-reineke/indent-blankline.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    main = 'ibl',
    opts = {
      indent = {
        -- Use a subtler character than the default so it doesn't compete
        -- with code visually. Change to '│' if you want more contrast.
        char = '▏',
      },
      scope = {
        -- Highlight the current scope's indent level (requires Treesitter)
        enabled = true,
        show_start = false, -- underline on scope open line can be noisy
        show_end = false,
      },
      exclude = {
        filetypes = {
          'help',
          'dashboard',
          'neo-tree',
          'Trouble',
          'trouble',
          'lazy',
          'mason',
          'notify',
          'toggleterm',
        },
      },
    },
  },
}
