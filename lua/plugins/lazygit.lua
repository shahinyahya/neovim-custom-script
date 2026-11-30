-- Git workflow: LazyGit (full TUI), Diffview (reviews / history / merges),
-- git-conflict (resolve merge conflicts inline). Requires `brew install lazygit`.
return {
  {
    'kdheepak/lazygit.nvim',
    cmd = { 'LazyGit', 'LazyGitConfig', 'LazyGitCurrentFile', 'LazyGitFilter', 'LazyGitFilterCurrentFile', 'LazyGitLog' },
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { '<leader>gg', '<cmd>LazyGit<cr>', desc = 'LazyGit' },
      { '<leader>gf', '<cmd>LazyGitCurrentFile<cr>', desc = 'LazyGit (current file repo)' },
      { '<leader>gl', '<cmd>LazyGitFilterCurrentFile<cr>', desc = 'LazyGit file [l]og' },
    },
    init = function()
      vim.g.lazygit_floating_window_scaling_factor = 0.95
    end,
  },

  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory', 'DiffviewToggleFiles' },
    keys = {
      { '<leader>gd', '<cmd>DiffviewOpen<cr>', desc = '[D]iff working tree' },
      { '<leader>gm', '<cmd>DiffviewOpen origin/HEAD...HEAD --imply-local<cr>', desc = 'Diff vs [m]ain (PR review)' },
      { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>', desc = 'File [h]istory' },
      { '<leader>gH', '<cmd>DiffviewFileHistory<cr>', desc = 'Branch [H]istory' },
      { '<leader>gh', ":'<,'>DiffviewFileHistory<cr>", mode = 'x', desc = 'Selection history' },
      { '<leader>gq', '<cmd>DiffviewClose<cr>', desc = '[Q]uit diffview' },
    },
    opts = {
      enhanced_diff_hl = true,
      view = { merge_tool = { layout = 'diff3_mixed' } },
    },
  },

  {
    'akinsho/git-conflict.nvim',
    version = '*',
    event = { 'BufReadPre', 'BufNewFile' },
    -- Default maps inside a conflict: co (ours) / ct (theirs) / cb (both) / c0 (none) / ]x [x (next/prev)
    opts = { disable_diagnostics = true },
    keys = {
      { '<leader>gx', '<cmd>GitConflictListQf<cr>', desc = 'Conflicts to quickfi[x]' },
    },
  },
}
