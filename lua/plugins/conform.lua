-- Formatting. Toggle format-on-save with `:FormatToggle` (or `:FormatToggle!` for the current buffer only)
local prettier = { 'prettierd', 'prettier', stop_after_first = true }

return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo', 'FormatToggle' },
  keys = {
    {
      '<leader>bf',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = '',
      desc = '[B]uffer [F]ormat',
    },
  },
  init = function()
    vim.api.nvim_create_user_command('FormatToggle', function(args)
      if args.bang then
        vim.b.disable_autoformat = not vim.b.disable_autoformat
        vim.notify('Format on save (buffer): ' .. (vim.b.disable_autoformat and 'off' or 'on'))
      else
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify('Format on save: ' .. (vim.g.disable_autoformat and 'off' or 'on'))
      end
    end, { desc = 'Toggle format on save', bang = true })
  end,
  opts = {
    notify_on_error = false,
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      local no_lsp_fallback = { c = true, cpp = true }
      return {
        timeout_ms = 1000,
        lsp_format = no_lsp_fallback[vim.bo[bufnr].filetype] and 'never' or 'fallback',
      }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      -- frontend
      javascript = prettier,
      javascriptreact = prettier,
      typescript = prettier,
      typescriptreact = prettier,
      vue = prettier,
      svelte = prettier,
      astro = prettier,
      html = prettier,
      css = prettier,
      scss = prettier,
      less = prettier,
      json = prettier,
      jsonc = prettier,
      yaml = prettier,
      graphql = prettier,
      markdown = prettier,
      -- backend
      python = { 'ruff_organize_imports', 'ruff_format' },
      go = { 'goimports', 'gofumpt' },
      rust = { 'rustfmt', lsp_format = 'fallback' },
      php = { 'pint', lsp_format = 'fallback' },
      blade = { 'blade-formatter' },
      sh = { 'shfmt' },
      bash = { 'shfmt' },
      zsh = { 'shfmt' },
    },
  },
}
