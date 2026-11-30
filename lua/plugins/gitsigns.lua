-- Git signs in the gutter, hunk staging/reset/preview and blame
return {
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '▎' },
        change = { text = '▎' },
        delete = { text = '' },
        topdelete = { text = '' },
        changedelete = { text = '▎' },
        untracked = { text = '▎' },
      },
      current_line_blame_opts = { delay = 300 },
      preview_config = { border = 'rounded' },
      on_attach = function(bufnr)
        local gs = require 'gitsigns'

        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        -- Navigation
        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gs.nav_hunk 'next'
          end
        end, 'Next git [c]hange')
        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gs.nav_hunk 'prev'
          end
        end, 'Previous git [c]hange')

        -- Actions (stage_hunk toggles: run it again on a staged hunk to unstage)
        map('v', '<leader>hs', function()
          gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end, 'Stage/unstage selection')
        map('v', '<leader>hr', function()
          gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end, 'Reset selection')
        map('n', '<leader>hs', gs.stage_hunk, 'Stage/unstage hunk')
        map('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
        map('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
        map('n', '<leader>hR', gs.reset_buffer, 'Reset buffer')
        map('n', '<leader>hp', gs.preview_hunk, 'Preview hunk')
        map('n', '<leader>hi', gs.preview_hunk_inline, 'Preview hunk inline')
        map('n', '<leader>hb', function()
          gs.blame_line { full = true }
        end, 'Blame line (full)')
        map('n', '<leader>hB', gs.blame, 'Blame whole file')
        map('n', '<leader>hd', gs.diffthis, 'Diff against index')
        map('n', '<leader>hD', function()
          gs.diffthis '@'
        end, 'Diff against last commit')
        map('n', '<leader>hq', gs.setqflist, 'Hunks to quickfix')

        -- Toggles
        map('n', '<leader>tb', gs.toggle_current_line_blame, '[T]oggle inline [b]lame')
        map('n', '<leader>tD', gs.preview_hunk_inline, '[T]oggle show [D]eleted (inline preview)')

        -- Text object: `ih` = inner hunk (e.g. `dih`, `vih`)
        map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Select hunk')
      end,
    },
  },
}
