return {
  'nvim-telescope/telescope.nvim',
  event = 'VimEnter',
  branch = 'master',
  dependencies = {
    'nvim-lua/plenary.nvim',
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make',
      cond = function()
        return vim.fn.executable 'make' == 1
      end,
    },
    { 'nvim-telescope/telescope-ui-select.nvim' },
    { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
  },
  -- [[ Configure Telescope ]]
  -- See `:help telescope` and `:help telescope.setup()`
  config = function()
    require('telescope').setup {
      defaults = {
        -- Disable tree sitter preview as workload
        preview = {
          treesitter = false,
        },
        file_ignore_patterns = { '%.git/', 'node_modules/', 'dist/', 'build/', '%.next/', 'vendor/', 'target/', '__pycache__/' },
        path_display = { 'truncate' },
        -- Include dotfiles (.env.example, .github/...) in live_grep
        vimgrep_arguments = { 'rg', '--color=never', '--no-heading', '--with-filename', '--line-number', '--column', '--smart-case', '--hidden' },
      },
      pickers = {
        find_files = { hidden = true },
      },
      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },
      },
    }

    -- Enable Telescope extensions if they are installed
    pcall(require('telescope').load_extension, 'fzf')
    pcall(require('telescope').load_extension, 'ui-select')

    -- See `:help telescope.builtin`
    local builtin = require 'telescope.builtin'
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = '[F]ind [H]elp' })
    -- <leader>fk is defined in lua/keymap_list.lua (VS Code-style full list)
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = '[F]ind [F]iles' })
    vim.keymap.set('n', '<leader>fr', builtin.oldfiles, { desc = '[F]ind [R]ecent' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = '[F]ind [B]uffers' })
    vim.keymap.set('n', '<leader>bb', builtin.buffers, { desc = '[F]ind [B]uffers' })
    vim.keymap.set('n', '<leader>fw', builtin.grep_string, { desc = '[F]ind current [W]ord' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = '[F]ind by [G]rep' })
    vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = '[F]ind [D]iagnostics' })
    vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
    vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]arch [S]elect Telescope' })
    vim.keymap.set('n', '<leader><leader>', builtin.oldfiles, { desc = '[ ] Find Recent Files' })

    -- Git pickers
    vim.keymap.set('n', '<leader>gs', builtin.git_status, { desc = 'Git [s]tatus (changed files)' })
    vim.keymap.set('n', '<leader>gc', builtin.git_commits, { desc = 'Git [c]ommits' })
    vim.keymap.set('n', '<leader>gC', builtin.git_bcommits, { desc = 'Git [C]ommits for buffer' })
    vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = 'Git [b]ranches (checkout)' })
    vim.keymap.set('n', '<leader>gS', builtin.git_stash, { desc = 'Git [S]tash' })
    vim.keymap.set('n', '<leader>fG', builtin.git_files, { desc = '[F]ind [G]it-tracked files' })

    -- Slightly advanced example of overriding default behavior and theme
    vim.keymap.set('n', '<leader>/', function()
      -- You can pass additional configuration to Telescope to change the theme, layout, etc.
      builtin.current_buffer_fuzzy_find { previewer = false }
    end, { desc = '[/] Fuzzily search in current buffer' })

    -- It's also possible to pass additional configuration options.
    --  See `:help telescope.builtin.live_grep()` for information about particular keys
    vim.keymap.set('n', '<leader>f/', function()
      builtin.live_grep {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
      }
    end, { desc = '[F]ind [/] in Open Files' })

    -- Shortcut for searching your Neovim configuration files
    vim.keymap.set('n', '<leader>sn', function()
      builtin.find_files { cwd = vim.fn.stdpath 'config' }
    end, { desc = '[S]earch [N]eovim files' })
  end,
}
