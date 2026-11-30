-- AI integration
--   * Claude Code  (coder/claudecode.nvim) – agentic chat/edits with native diff review. Uses the `claude` CLI.
--   * GitHub Copilot (zbirenbaum/copilot.lua) – inline ghost-text completions. Run `:Copilot auth` once.
--
-- Option (⌥) works as Alt/Meta because Ghostty has `macos-option-as-alt = true`.
return {
  {
    'coder/claudecode.nvim',
    cond = vim.fn.executable 'claude' == 1,
    dependencies = { 'folke/snacks.nvim' },
    cmd = { 'ClaudeCode', 'ClaudeCodeFocus', 'ClaudeCodeSend', 'ClaudeCodeAdd', 'ClaudeCodeTreeAdd' },
    opts = {
      terminal = {
        split_side = 'right',
        split_width_percentage = 0.38,
      },
      diff_opts = { vertical_split = true, open_in_current_tab = true },
    },
    keys = {
      { '<leader>ac', '<cmd>ClaudeCode<cr>', desc = 'Toggle Claude' },
      { '<leader>af', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focus Claude' },
      { '<leader>ar', '<cmd>ClaudeCode --resume<cr>', desc = 'Resume Claude session' },
      { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continue last Claude session' },
      { '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Select Claude model' },
      { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Add current buffer to Claude' },
      { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Send selection to Claude' },
      { '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', desc = 'Add file (from oil/tree)', ft = { 'oil', 'neo-tree' } },
      { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Accept Claude diff' },
      { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Deny Claude diff' },
      -- Quick toggle from anywhere, including the Claude terminal itself
      { '<C-,>', '<cmd>ClaudeCodeFocus<cr>', mode = { 'n', 't' }, desc = 'Toggle/focus Claude' },
    },
  },

  -- snacks is only used here as the terminal backend for Claude Code
  { 'folke/snacks.nvim', lazy = true, opts = {} },

  {
    'zbirenbaum/copilot.lua',
    cond = vim.fn.executable 'node' == 1,
    cmd = 'Copilot',
    event = 'InsertEnter',
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        hide_during_completion = true,
        keymap = {
          accept = '<M-l>', -- ⌥l  accept whole suggestion (Tab also works when the cmp menu is closed)
          accept_word = '<M-w>', -- ⌥w  accept next word
          accept_line = '<M-j>', -- ⌥j  accept next line
          next = '<M-]>',
          prev = '<M-[>',
          dismiss = '<C-]>',
        },
      },
      panel = { enabled = false },
      filetypes = {
        markdown = true,
        gitcommit = true,
        yaml = true,
        help = false,
        ['.'] = false,
        sh = function()
          -- never send .env files to Copilot
          return not string.match(vim.fs.basename(vim.api.nvim_buf_get_name(0)), '^%.env.*')
        end,
      },
    },
    keys = {
      {
        '<leader>tc',
        function()
          require('copilot.suggestion').toggle_auto_trigger()
          vim.notify('Copilot auto-trigger: ' .. (vim.b.copilot_suggestion_auto_trigger and 'on' or 'off'))
        end,
        desc = '[T]oggle [C]opilot suggestions',
      },
    },
  },
}
