-- VS Code-style multiple cursors (vim-visual-multi)
--
--   Ctrl-N        select word under cursor / add next occurrence   (VS Code ⌘D)
--   q             skip this occurrence, go to next
--   Q             remove current cursor
--   ⌘⇧L           select ALL occurrences                           (VS Code ⌘⇧L)
--   ⌥⌘↓ / ⌥⌘↑     add cursor below / above                         (VS Code ⌥⌘↓)
--   Tab           switch between cursor mode and extend (selection) mode
--   Esc           exit multi-cursor
-- Then type normally: i / a / c / d / etc. apply to every cursor.
return {
  'mg979/vim-visual-multi',
  branch = 'master',
  keys = {
    { '<C-n>', mode = { 'n', 'x' }, desc = 'Multi-cursor: add next match' },
    { '<D-L>', mode = { 'n', 'x' }, desc = 'Multi-cursor: select all matches' },
    { '<D-M-Down>', desc = 'Multi-cursor: add cursor below' },
    { '<D-M-Up>', desc = 'Multi-cursor: add cursor above' },
  },
  init = function()
    vim.g.VM_default_mappings = 1
    vim.g.VM_maps = {
      ['Find Under'] = '<C-n>',
      ['Find Subword Under'] = '<C-n>',
      ['Select All'] = '<D-L>',
      ['Visual All'] = '<D-L>',
      ['Add Cursor Down'] = '<D-M-Down>',
      ['Add Cursor Up'] = '<D-M-Up>',
    }
  end,
}
