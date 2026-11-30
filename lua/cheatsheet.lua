-- Keymap board: opens ~/.config/nvim/cheatsheet.md in a floating window.
-- Open with <leader>? or :Cheatsheet. Edit the markdown file to add your own notes.
local M = {}

local path = vim.fn.stdpath 'config' .. '/cheatsheet.md'

function M.open()
  local lines = vim.fn.readfile(path)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = 'wipe'

  local width = math.min(100, vim.o.columns - 4)
  local height = math.min(#lines, vim.o.lines - 6)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - width) / 2),
    style = 'minimal',
    border = 'rounded',
    title = ' Keymaps  ·  / search  ·  s live list  ·  q close ',
    title_pos = 'center',
  })
  vim.bo[buf].filetype = 'markdown' -- set after the window opens so ft autocmds apply to this float only
  vim.wo[win].wrap = false
  vim.wo[win].cursorline = true
  vim.wo[win].spell = false
  vim.wo[win].conceallevel = 0

  local close = function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end
  local opts = { buffer = buf, nowait = true, silent = true }
  vim.keymap.set('n', 'q', close, opts)
  vim.keymap.set('n', '<Esc>', close, opts)
  vim.keymap.set('n', 's', function()
    close()
    require('keymap_list').open()
  end, opts)
end

vim.api.nvim_create_user_command('Cheatsheet', M.open, { desc = 'Show keymap board' })
-- <leader>? now opens the full VS Code-style list (lua/keymap_list.lua); Ctrl-b there opens this board.

return M
