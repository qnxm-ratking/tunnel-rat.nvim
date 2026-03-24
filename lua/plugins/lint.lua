-- lua/plugins/lint.lua
--
-- Linting via nvim-lint. Linters are installed through Mason.
--
-- Required Mason packages (install with :MasonInstall or ensure_installed
-- in your Mason setup block in init.lua):
--   markdownlint
--   eslint_d
--   ruff
--   hadolint        (Dockerfile)
--   jsonlint
--
-- Note: eslint_d is a long-running daemon that makes eslint effectively
-- instant. It picks up your project's .eslintrc / eslint.config.* automatically.
-- If a project has no eslint config, eslint_d silently does nothing.

return {
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require 'lint'

      -- ───────────────────────────────────────────────────────────────────────
      -- Linter assignments per filetype
      -- ───────────────────────────────────────────────────────────────────────
      lint.linters_by_ft = {
        -- Markup / docs
        markdown = { 'markdownlint' },

        -- Web — JS/TS/JSX/TSX all go through eslint_d
        javascript = { 'eslint_d' },
        javascriptreact = { 'eslint_d' },
        typescript = { 'eslint_d' },
        typescriptreact = { 'eslint_d' },

        -- Python — ruff covers style, lint, and import sorting
        -- python = { 'ruff' },

        -- Infrastructure
        dockerfile = { 'hadolint' },

        -- Data / config
        json = { 'jsonlint' },
      }

      -- ───────────────────────────────────────────────────────────────────────
      -- eslint_d: only run if the project actually has an eslint config.
      -- This prevents eslint_d from spitting errors in non-JS projects or
      -- repos that intentionally have no eslint setup.
      -- ───────────────────────────────────────────────────────────────────────
      local eslint_config_files = {
        '.eslintrc',
        '.eslintrc.js',
        '.eslintrc.cjs',
        '.eslintrc.json',
        '.eslintrc.yaml',
        '.eslintrc.yml',
        'eslint.config.js',
        'eslint.config.mjs',
        'eslint.config.cjs',
      }

      local function has_eslint_config()
        local root = vim.fn.getcwd()
        for _, file in ipairs(eslint_config_files) do
          if vim.uv.fs_stat(root .. '/' .. file) then return true end
        end
        -- also check package.json for an "eslintConfig" key
        local pkg = root .. '/package.json'
        if vim.uv.fs_stat(pkg) then
          local ok, content = pcall(vim.fn.readfile, pkg)
          if ok then
            local joined = table.concat(content, '')
            if joined:find '"eslintConfig"' then return true end
          end
        end
        return false
      end

      -- ───────────────────────────────────────────────────────────────────────
      -- Autocmd: trigger linting on the right events
      -- ───────────────────────────────────────────────────────────────────────
      local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })

      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
          -- Skip non-modifiable buffers (LSP hover popups, help pages, etc.)
          if not vim.bo.modifiable then return end

          local ft = vim.bo.filetype
          local js_fts = { javascript = true, javascriptreact = true, typescript = true, typescriptreact = true }

          -- For JS/TS filetypes, skip if no eslint config is found
          if js_fts[ft] and not has_eslint_config() then return end

          lint.try_lint()
        end,
      })
    end,
  },
}
