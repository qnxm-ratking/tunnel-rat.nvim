-- lua/plugins/debug.lua
--
-- Debug Adapter Protocol (DAP) support.
-- Adapters configured:
--   Go      — via nvim-dap-go + delve
--   Python  — via debugpy (FastAPI / scripts)
--
-- Mason will auto-install the adapters listed in ensure_installed.
-- For FastAPI debugging, launch your app with:
--   python -m debugpy --listen 5678 --wait-for-client -m uvicorn main:app --reload
-- then use the "Attach" configuration defined below.

return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'rcarriga/nvim-dap-ui',
      'nvim-neotest/nvim-nio',
      'mason-org/mason.nvim',
      'jay-babu/mason-nvim-dap.nvim',
      'leoluz/nvim-dap-go',
      'mfussenegger/nvim-dap-python',
    },
    keys = {
      { '<F5>', function() require('dap').continue() end, desc = 'Debug: Start / Continue' },
      { '<F1>', function() require('dap').step_into() end, desc = 'Debug: Step Into' },
      { '<F2>', function() require('dap').step_over() end, desc = 'Debug: Step Over' },
      { '<F3>', function() require('dap').step_out() end, desc = 'Debug: Step Out' },
      { '<F4>', function() require('dap').run_to_cursor() end, desc = 'Debug: Run to Cursor' },
      { '<F7>', function() require('dapui').toggle() end, desc = 'Debug: Toggle UI' },
      { '<leader>b', function() require('dap').toggle_breakpoint() end, desc = 'Debug: Toggle [B]reakpoint' },
      { '<leader>B', function() require('dap').set_breakpoint(vim.fn.input 'Condition: ') end, desc = 'Debug: Conditional [B]reakpoint' },
      { '<leader>dl', function() require('dap').set_breakpoint(nil, nil, vim.fn.input 'Log: ') end, desc = 'Debug: [L]og point' },
      { '<leader>dr', function() require('dap').repl.open() end, desc = 'Debug: Open [R]EPL' },
      { '<leader>dR', function() require('dap').run_last() end, desc = 'Debug: [R]e-run last session' },
    },
    config = function()
      local dap = require 'dap'
      local dapui = require 'dapui'

      -- ───────────────────────────────────────────────────────────────────────
      -- Mason adapter installation
      -- ───────────────────────────────────────────────────────────────────────
      require('mason-nvim-dap').setup {
        automatic_installation = true,
        handlers = {},
        ensure_installed = {
          'delve', -- Go
          'debugpy', -- Python
        },
      }

      -- ───────────────────────────────────────────────────────────────────────
      -- DAP UI
      -- ───────────────────────────────────────────────────────────────────────
      dapui.setup {
        icons = { expanded = '▾', collapsed = '▸', current_frame = '▸' },
        controls = {
          icons = {
            pause = '⏸',
            play = '▶',
            step_into = '⏎',
            step_over = '⏭',
            step_out = '⏮',
            step_back = '⏪',
            run_last = '▶▶',
            terminate = '⏹',
            disconnect = '⏏',
          },
        },
        layouts = {
          {
            elements = {
              { id = 'scopes', size = 0.40 },
              { id = 'breakpoints', size = 0.20 },
              { id = 'stacks', size = 0.20 },
              { id = 'watches', size = 0.20 },
            },
            size = 40,
            position = 'left',
          },
          {
            elements = {
              { id = 'repl', size = 0.5 },
              { id = 'console', size = 0.5 },
            },
            size = 12,
            position = 'bottom',
          },
        },
      }

      -- Auto open/close UI with session lifecycle
      dap.listeners.after.event_initialized['dapui_config'] = dapui.open
      dap.listeners.before.event_terminated['dapui_config'] = dapui.close
      dap.listeners.before.event_exited['dapui_config'] = dapui.close

      -- ───────────────────────────────────────────────────────────────────────
      -- Go — nvim-dap-go wraps delve
      -- ───────────────────────────────────────────────────────────────────────
      require('dap-go').setup {
        delve = {
          detached = vim.fn.has 'win32' == 0,
        },
      }

      -- ───────────────────────────────────────────────────────────────────────
      -- Python — nvim-dap-python wraps debugpy
      -- Points at the Mason-managed debugpy install so it works without a venv.
      -- ───────────────────────────────────────────────────────────────────────
      local mason_path = vim.fn.stdpath 'data' .. '/mason'
      local debugpy_python = mason_path .. '/packages/debugpy/venv/bin/python'

      require('dap-python').setup(debugpy_python)

      -- Add an "Attach" config for connecting to a running process.
      -- Use this when debugging a live FastAPI app started with:
      --   python -m debugpy --listen 5678 --wait-for-client -m uvicorn main:app
      table.insert(dap.configurations.python, {
        type = 'python',
        request = 'attach',
        name = 'Attach to running process (port 5678)',
        connect = { host = '127.0.0.1', port = 5678 },
        pathMappings = {
          {
            localRoot = '${workspaceFolder}',
            remoteRoot = '.',
          },
        },
      })

      -- ───────────────────────────────────────────────────────────────────────
      -- Breakpoint icons (requires Nerd Font)
      -- ───────────────────────────────────────────────────────────────────────
      local icons = vim.g.have_nerd_font and { Breakpoint = '', BreakpointCondition = '', LogPoint = '', Stopped = '' }
        or { Breakpoint = '●', BreakpointCondition = '⊜', LogPoint = '◆', Stopped = '⭔' }

      vim.fn.sign_define('DapBreakpoint', { text = icons.Breakpoint, texthl = 'DapBreakpoint' })
      vim.fn.sign_define('DapBreakpointCondition', { text = icons.BreakpointCondition, texthl = 'DapBreakpoint' })
      vim.fn.sign_define('DapLogPoint', { text = icons.LogPoint, texthl = 'DapLogPoint' })
      vim.fn.sign_define('DapStopped', { text = icons.Stopped, texthl = 'DapStopped', linehl = 'DapStopped', numhl = 'DapStopped' })
    end,
  },
}
