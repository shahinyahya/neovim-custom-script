-- VS Code-style tabs for open files
return {
  'akinsho/bufferline.nvim',
  version = '*',
  event = 'VeryLazy',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  keys = {
    { '<S-l>', '<cmd>BufferLineCycleNext<cr>', desc = 'Next tab' },
    { '<S-h>', '<cmd>BufferLineCyclePrev<cr>', desc = 'Previous tab' },
    { '<leader>bp', '<cmd>BufferLineTogglePin<cr>', desc = '[B]uffer: toggle [p]in' },
    { '<leader>bo', '<cmd>BufferLineCloseOthers<cr>', desc = '[B]uffer: close [o]thers' },
    { '<leader>bl', '<cmd>BufferLineCloseLeft<cr>', desc = '[B]uffer: close to the [l]eft' },
    { '<leader>br', '<cmd>BufferLineCloseRight<cr>', desc = '[B]uffer: close to the [r]ight' },
    { '<leader>bj', '<cmd>BufferLinePick<cr>', desc = '[B]uffer: [j]ump (pick by letter)' },
    { '<leader>b<', '<cmd>BufferLineMovePrev<cr>', desc = '[B]uffer: move tab left' },
    { '<leader>b>', '<cmd>BufferLineMoveNext<cr>', desc = '[B]uffer: move tab right' },
  },
  opts = {
    options = {
      diagnostics = 'nvim_lsp',
      always_show_bufferline = true,
      show_buffer_close_icons = true,
      close_command = function(n)
        -- keep the window open when closing a tab (same as <leader>bd)
        if n == vim.api.nvim_get_current_buf() then
          vim.cmd 'bprevious'
        end
        pcall(vim.api.nvim_buf_delete, n, {})
      end,
      offsets = {
        { filetype = 'neo-tree', text = 'Explorer', highlight = 'Directory', text_align = 'left', separator = true },
      },
    },
  },
}
