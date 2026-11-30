-- Debugging (nvim-dap) — VS Code-style keys.
--
-- JS/TS (Node, browser via Chrome, React/Vue/Next...) uses vscode-js-debug from Mason (`js-debug-adapter`),
-- the same debugger VS Code ships. A project's `.vscode/launch.json` is picked up automatically.
--
-- Note: on a Mac keyboard F-keys need `fn` unless you enable
-- System Settings → Keyboard → "Use F1, F2, etc. keys as standard function keys".
-- The <leader>d… keys work either way.

local has_go = vim.fn.executable 'go' == 1

local function dap(fn, ...)
  local args = { ... }
  return function()
    require('dap')[fn](unpack(args))
  end
end

return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui',
    'nvim-neotest/nvim-nio',
    { 'theHamsta/nvim-dap-virtual-text', opts = {} },
    { 'leoluz/nvim-dap-go', cond = has_go },
  },
  keys = {
    -- VS Code keys
    { '<F5>', dap 'continue', desc = 'Debug: Start/Continue' },
    { '<S-F5>', dap 'terminate', desc = 'Debug: Stop' },
    { '<F9>', dap 'toggle_breakpoint', desc = 'Debug: Toggle breakpoint' },
    { '<F10>', dap 'step_over', desc = 'Debug: Step over' },
    { '<F11>', dap 'step_into', desc = 'Debug: Step into' },
    { '<S-F11>', dap 'step_out', desc = 'Debug: Step out' },
    -- Leader keys (no fn key needed)
    { '<leader>db', dap 'toggle_breakpoint', desc = '[D]ebug: toggle [b]reakpoint' },
    {
      '<leader>dB',
      function()
        require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end,
      desc = '[D]ebug: conditional [B]reakpoint',
    },
    { '<leader>dc', dap 'continue', desc = '[D]ebug: start/[c]ontinue' },
    { '<leader>dn', dap 'step_over', desc = '[D]ebug: step over ([n]ext)' },
    { '<leader>di', dap 'step_into', desc = '[D]ebug: step [i]nto' },
    { '<leader>do', dap 'step_out', desc = '[D]ebug: step [o]ut' },
    { '<leader>dl', dap 'run_last', desc = '[D]ebug: run [l]ast' },
    { '<leader>dt', dap 'terminate', desc = '[D]ebug: [t]erminate' },
    { '<leader>dr', dap 'repl.toggle', desc = '[D]ebug: toggle [R]EPL' },
    {
      '<leader>du',
      function()
        require('dapui').toggle()
      end,
      desc = '[D]ebug: toggle [U]I',
    },
    {
      '<leader>de',
      function()
        require('dapui').eval()
      end,
      mode = { 'n', 'x' },
      desc = '[D]ebug: [e]valuate expression',
    },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    dapui.setup()
    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    -- Gutter signs
    vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
    vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
    local icons = vim.g.have_nerd_font
        and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
      or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
    for type, icon in pairs(icons) do
      local hl = type == 'Stopped' and 'DapStop' or 'DapBreak'
      vim.fn.sign_define('Dap' .. type, { text = icon, texthl = hl, numhl = hl })
    end

    -- [[ JavaScript / TypeScript (vscode-js-debug) ]]
    local js_debug = vim.fn.stdpath 'data' .. '/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js'
    local server = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = { command = 'node', args = { js_debug, '${port}' } },
    }
    dap.adapters['pwa-node'] = server
    dap.adapters['pwa-chrome'] = server
    -- Allow `"type": "node"` / `"type": "chrome"` from VS Code launch.json files
    for alias, real in pairs { node = 'pwa-node', chrome = 'pwa-chrome' } do
      dap.adapters[alias] = vim.tbl_extend('force', server, {
        enrich_config = function(config, on_config)
          on_config(vim.tbl_extend('force', config, { type = real }))
        end,
      })
    end

    local js_configs = {
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Node: run current file',
        program = '${file}', -- Node 22+ runs .ts files directly
        cwd = '${workspaceFolder}',
        sourceMaps = true,
      },
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Node: npm run dev',
        runtimeExecutable = 'npm',
        runtimeArgs = { 'run', 'dev' },
        cwd = '${workspaceFolder}',
        sourceMaps = true,
        console = 'integratedTerminal',
      },
      {
        type = 'pwa-node',
        request = 'attach',
        name = 'Node: attach to process',
        processId = function()
          return require('dap.utils').pick_process()
        end,
        cwd = '${workspaceFolder}',
      },
      {
        type = 'pwa-chrome',
        request = 'launch',
        name = 'Chrome: debug frontend (localhost)',
        url = function()
          return vim.fn.input('URL: ', 'http://localhost:5173')
        end,
        webRoot = '${workspaceFolder}',
        sourceMaps = true,
      },
    }
    for _, ft in ipairs { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact', 'vue', 'svelte' } do
      dap.configurations[ft] = js_configs
    end

    -- [[ Go ]]
    if has_go then
      require('dap-go').setup()
    end
  end,
}
