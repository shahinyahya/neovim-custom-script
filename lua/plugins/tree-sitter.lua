-- Treesitter (`main` branch — the old `master` branch doesn't support Neovim 0.12)
-- Parsers are compiled with the `tree-sitter` CLI: `brew install tree-sitter-cli`
local parsers = {
  -- core
  'bash', 'c', 'diff', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc', 'regex',
  -- frontend
  'html', 'css', 'scss', 'javascript', 'typescript', 'tsx', 'jsdoc', 'json', 'vue', 'svelte', 'astro', 'graphql',
  -- backend / config
  'python', 'go', 'gomod', 'gosum', 'rust', 'php', 'phpdoc', 'sql', 'java',
  -- laravel (blade templates inject php_only for {{ }} / @php blocks)
  'blade', 'php_only',
  'yaml', 'toml', 'dockerfile', 'make', 'http', 'prisma',
  -- git
  'git_config', 'git_rebase', 'gitattributes', 'gitcommit', 'gitignore',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'

      if vim.fn.executable 'tree-sitter' == 1 then
        ts.install(parsers)
      else
        vim.notify('tree-sitter CLI missing: run `brew install tree-sitter-cli`', vim.log.levels.WARN)
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
            return
          end
          -- Treesitter-based folding & indentation
          vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo[0][0].foldmethod = 'expr'
          vim.wo[0][0].foldlevel = 99 -- open files fully expanded
          if lang ~= 'ruby' and lang ~= 'yaml' then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Auto close & rename HTML/JSX/Vue tags
  {
    'windwp/nvim-ts-autotag',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
  },

  -- Correct comment strings inside JSX/TSX/Vue etc. (works with built-in `gc`)
  {
    'folke/ts-comments.nvim',
    event = 'VeryLazy',
    opts = {},
  },
}
