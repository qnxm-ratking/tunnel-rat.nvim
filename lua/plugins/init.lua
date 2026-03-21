-- lua/plugins/init.lua
--
-- Entry point for custom plugins.
-- All plugins have been moved to their own files:
--
--   ui.lua         — colorscheme, lualine, startup screen
--   git.lua        — gitsigns, git.nvim
--   editor.lua     — autopairs, nvim-ts-autotag, indent-blankline
--   navigation.lua — neo-tree, harpoon
--   lint.lua       — nvim-lint (markdownlint, eslint_d, ruff, hadolint)
--   debug.lua      — nvim-dap (Go + Python / FastAPI)
--
-- Add new one-off plugins here before they grow large enough to warrant
-- their own file.

return {
  {
    'greggh/claude-code.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim', -- Required for git operations
    },
    config = function() require('claude-code').setup() end,
  },
}
