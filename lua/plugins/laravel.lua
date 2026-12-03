-- Laravel + Blade
--   laravel.nvim : artisan / routes / make / related-file pickers, `gf` on views, routes, config...
--   blade-nav    : `gf` + completion for view(), @include, @extends, <x-component>, route(), etc.
-- Both need PHP on your PATH (`brew install php composer`); laravel.nvim also needs ripgrep.
-- Health checks: `:checkhealth laravel` and `:checkhealth blade-nav`.
return {
  {
    'adalessa/laravel.nvim',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'nvim-lua/plenary.nvim',
      'nvim-neotest/nvim-nio',
    },
    ft = { 'php', 'blade' },
    event = { 'BufEnter composer.json' },
    keys = {
      { '<leader>ll', function() Laravel.pickers.laravel() end, desc = '[L]aravel: picker' },
      { '<leader>la', function() Laravel.pickers.artisan() end, desc = '[L]aravel: [A]rtisan' },
      { '<leader>lr', function() Laravel.pickers.routes() end, desc = '[L]aravel: [R]outes' },
      { '<leader>lm', function() Laravel.pickers.make() end, desc = '[L]aravel: [M]ake' },
      { '<leader>lo', function() Laravel.pickers.resources() end, desc = '[L]aravel: res[O]urces' },
      { '<leader>lR', function() Laravel.pickers.related() end, desc = '[L]aravel: [R]elated files' },
      { '<leader>lc', function() Laravel.pickers.commands() end, desc = '[L]aravel: custom [C]ommands' },
      { '<leader>lv', function() Laravel.commands.run 'view:finder' end, desc = '[L]aravel: [V]iew finder' },
      { '<leader>lt', function() Laravel.commands.run 'actions' end, desc = '[L]aravel: code ac[T]ions' },
      { '<leader>lh', function() Laravel.run 'artisan docs' end, desc = '[L]aravel: docs ([H]elp)' },
      { '<leader>le', function() Laravel.commands.run 'env:configure' end, desc = '[L]aravel: [E]nv (local/sail/herd...)' },
      {
        'gf',
        function()
          if Laravel.app('gf').cursorOnResource() then
            return "<cmd>lua Laravel.commands.run('gf')<cr>"
          end
          return 'gf'
        end,
        expr = true,
        noremap = true,
        ft = { 'php', 'blade' },
        desc = 'Laravel: go to resource',
      },
    },
    opts = {
      features = {
        pickers = { provider = 'telescope' },
      },
    },
  },

  {
    'ricardoramirezr/blade-nav.nvim',
    dependencies = { 'hrsh7th/nvim-cmp' },
    ft = { 'blade', 'php' },
    opts = {},
  },
}
