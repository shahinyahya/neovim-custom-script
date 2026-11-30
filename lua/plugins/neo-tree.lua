-- VS Code-style file explorer sidebar. Toggle with ⌘B or <leader>E.
-- (Oil stays on `-` for quick file edits/renames.)
return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  cmd = 'Neotree',
  keys = {
    { '<leader>E', '<cmd>Neotree toggle reveal<cr>', desc = 'File [E]xplorer (sidebar)' },
    { '<leader>gE', '<cmd>Neotree toggle git_status<cr>', desc = 'Git changed files (sidebar)' },
  },
  opts = {
    close_if_last_window = true,
    popup_border_style = 'rounded',
    sources = { 'filesystem', 'buffers', 'git_status' },
    source_selector = { winbar = true }, -- tabs: Files | Buffers | Git
    window = {
      width = 32,
      mappings = {
        ['<space>'] = 'none', -- keep <leader> working inside the tree
        ['l'] = 'open',
        ['h'] = 'close_node',
        ['P'] = { 'toggle_preview', config = { use_float = true } },
      },
    },
    filesystem = {
      hijack_netrw_behavior = 'disabled', -- Oil handles `nvim .`
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
      filtered_items = {
        visible = true, -- show dotfiles, dimmed
        hide_gitignored = false,
        never_show = { '.DS_Store', '.git' },
      },
    },
  },
}
