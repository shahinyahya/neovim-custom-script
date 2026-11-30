-- VS Code-style "Keyboard Shortcuts" list.
-- A searchable table of EVERY active keymap: Command │ Keybinding │ When │ Source
-- Generated live from Neovim, so it is always complete (config + plugins + built-ins
-- + buffer-local LSP/git keys of the file you opened it from).
--
--   <leader>?   open it          (also <leader>fk)
--   type        filter by command, key, mode or source (e.g. "git", "⌘", "debug", "Insert")
--   Enter       run the selected keymap
--   Ctrl-o      open the file/line where the keymap is defined
--   Ctrl-b      open the hand-written keymap board (:Cheatsheet)
local M = {}

local MODES = { n = 'Normal', i = 'Insert', v = 'Visual', x = 'Visual', s = 'Select', o = 'Operator', t = 'Terminal', c = 'Command', l = 'Lang' }
local MODE_ORDER = { 'n', 'v', 'x', 's', 'o', 'i', 'c', 't' }

local NAMED = {
  Space = 'Space', CR = 'Enter', Esc = 'Esc', Tab = 'Tab', BS = 'Backspace', Del = 'Delete',
  Up = '↑', Down = '↓', Left = '←', Right = '→', lt = '<', Bslash = '\\', Bar = '|',
}
local MODS = { D = '⌘', M = '⌥', A = '⌥', C = 'Ctrl-', S = '⇧' }

-- "<D-S-p>" -> "⌘⇧P", "<C-w>" -> "Ctrl-W", "<leader>ff" -> "Space f f"
local function pretty(lhs)
  local raw = vim.fn.keytrans(vim.keycode(lhs))
  local out = {}
  local i = 1
  while i <= #raw do
    local tok = raw:match('^<[^<>]+>', i)
    if tok then
      i = i + #tok
      local inner = tok:sub(2, -2)
      local mods, key = '', inner
      while key:match '^[DMACS]%-.' do
        mods = mods .. MODS[key:sub(1, 1)]
        key = key:sub(3)
      end
      key = NAMED[key] or key
      if #key == 1 and mods ~= '' then
        -- <D-P> means ⌘⇧P
        if key:match '%u' and (mods:find('⌘', 1, true) or mods:find('⌥', 1, true)) and not mods:find('⇧', 1, true) then
          mods = mods .. '⇧'
        end
        key = key:upper()
      end
      table.insert(out, mods .. key)
    else
      table.insert(out, raw:sub(i, i))
      i = i + 1
    end
  end
  return table.concat(out, ' ')
end

-- Work out which plugin / file defined a mapping
local config_dir = vim.fn.stdpath 'config'
local function source_of(m)
  local file, line
  if m.callback then
    local info = debug.getinfo(m.callback, 'S')
    if info and info.source:sub(1, 1) == '@' then
      file, line = info.source:sub(2), info.linedefined
    end
  elseif m.sid and m.sid > 0 then
    local si = vim.fn.getscriptinfo { sid = m.sid }[1]
    file, line = si and si.name, m.lnum
  end
  if not file then
    return 'Neovim built-in', nil, nil
  end
  file = vim.fs.normalize(file)
  local label
  local plugin = file:match '/lazy/([^/]+)/'
  if file:find('lazy.nvim/lua/lazy/core/handler', 1, true) then
    label = 'plugin (lazy-loaded)'
  elseif plugin then
    label = plugin
  elseif file:sub(1, #config_dir) == config_dir then
    -- string-rhs maps report the requiring script (init.lua), not the real file
    label = m.callback and ('config: ' .. file:sub(#config_dir + 2)) or 'config'
  elseif file:find('/runtime/', 1, true) or file:find('vim/_', 1, true) then
    label = 'Neovim built-in'
  else
    label = vim.fn.fnamemodify(file, ':t')
  end
  return label, file, line
end

-- Lazy-loaded plugin keys are stub mappings owned by lazy.nvim: find the real plugin
local function lazy_key_owners()
  local owners, any = {}, {}
  local ok, cfg = pcall(require, 'lazy.core.config')
  if not ok then
    return owners
  end
  for name, plugin in pairs(cfg.plugins) do
    local keys = plugin._ and plugin._.handlers and plugin._.handlers.keys or {}
    for _, k in pairs(keys) do
      local modes = type(k.mode) == 'table' and k.mode or { k.mode or 'n' }
      for _, mode in ipairs(modes) do
        -- mode '' means normal + visual + select + operator-pending
        for _, m in ipairs(mode == '' and { 'n', 'v', 'x', 's', 'o' } or mode == 'v' and { 'v', 'x' } or { mode }) do
          owners[m .. pretty(k.lhs)] = name
        end
        any[pretty(k.lhs)] = name
      end
    end
  end
  return owners, any
end

local function collect(bufnr)
  local owners, owners_any = lazy_key_owners()
  local merged, list = {}, {}
  local function add(m, mode, is_buf)
    local lhs = m.lhs or ''
    if lhs:find('<Plug>', 1, true) or lhs:find('<SNR>', 1, true) or lhs == '' then
      return
    end
    local key = pretty(lhs)
    local src, file, line = source_of(m)
    -- keys declared in a lazy.nvim plugin spec belong to that plugin
    if not is_buf and (owners[mode .. key] or (src == 'plugin (lazy-loaded)' and owners_any[key])) then
      src = owners[mode .. key] or owners_any[key]
    end
    local desc = m.desc or (m.rhs and m.rhs ~= '' and m.rhs) or '(lua function)'
    local id = key .. '\0' .. desc .. '\0' .. src
    local e = merged[id]
    if not e then
      e = { key = key, lhs = lhs, desc = desc, source = src, file = file, line = line, modes = {}, buffer = is_buf }
      merged[id] = e
      table.insert(list, e)
    end
    local mname = MODES[mode] or mode
    if not vim.tbl_contains(e.modes, mname) then
      table.insert(e.modes, mname)
    end
    e.raw_modes = e.raw_modes or {}
    e.raw_modes[mode] = true
  end
  for _, mode in ipairs(MODE_ORDER) do
    for _, m in ipairs(vim.api.nvim_buf_get_keymap(bufnr, mode)) do
      add(m, mode, true)
    end
    for _, m in ipairs(vim.api.nvim_get_keymap(mode)) do
      add(m, mode, false)
    end
  end
  for _, e in ipairs(list) do
    e.when = table.concat(e.modes, ', ') .. (e.buffer and ' · this file' or '')
  end
  table.sort(list, function(a, b)
    return a.desc:lower() < b.desc:lower()
  end)
  return list
end

function M.open()
  local bufnr = vim.api.nvim_get_current_buf()
  local entries = collect(bufnr)

  local pickers = require 'telescope.pickers'
  local finders = require 'telescope.finders'
  local conf = require('telescope.config').values
  local actions = require 'telescope.actions'
  local state = require 'telescope.actions.state'
  local entry_display = require 'telescope.pickers.entry_display'

  local displayer = entry_display.create {
    separator = ' │ ',
    items = { { width = 0.42 }, { width = 18 }, { width = 22 }, { remaining = true } },
  }

  pickers
    .new({}, {
      prompt_title = 'Keyboard Shortcuts (' .. #entries .. ')   Enter run · Ctrl-o go to definition · Ctrl-b board',
      results_title = 'Command │ Keybinding │ When │ Provided by',
      layout_strategy = 'horizontal',
      layout_config = { width = 0.95, height = 0.9, prompt_position = 'top' },
      sorting_strategy = 'ascending',
      previewer = false,
      finder = finders.new_table {
        results = entries,
        entry_maker = function(e)
          return {
            value = e,
            ordinal = table.concat({ e.desc, e.key, e.when, e.source }, ' '),
            display = function()
              return displayer {
                e.desc,
                { e.key, 'Special' },
                { e.when, 'Comment' },
                { e.source, e.buffer and 'Type' or 'Directory' },
              }
            end,
          }
        end,
      },
      sorter = conf.generic_sorter {},
      attach_mappings = function(prompt_bufnr, map)
        actions.select_default:replace(function()
          local sel = state.get_selected_entry()
          actions.close(prompt_bufnr)
          if not sel then
            return
          end
          local e = sel.value
          if e.raw_modes.n then
            vim.api.nvim_feedkeys(vim.keycode(e.lhs), 'm', false)
          else
            vim.notify(e.key .. ' works in ' .. e.when .. ' mode', vim.log.levels.INFO)
          end
        end)
        local goto_def = function()
          local sel = state.get_selected_entry()
          if not sel or not sel.value.file then
            vim.notify('Defined inside Neovim itself (no source file)', vim.log.levels.INFO)
            return
          end
          actions.close(prompt_bufnr)
          vim.cmd.edit(vim.fn.fnameescape(sel.value.file))
          if sel.value.line and sel.value.line > 0 then
            pcall(vim.api.nvim_win_set_cursor, 0, { sel.value.line, 0 })
          end
        end
        map({ 'i', 'n' }, '<C-o>', goto_def)
        map({ 'i', 'n' }, '<C-b>', function()
          actions.close(prompt_bufnr)
          require('cheatsheet').open()
        end)
        return true
      end,
    })
    :find()
end

vim.api.nvim_create_user_command('Keymaps', M.open, { desc = 'VS Code-style list of all keymaps' })
vim.keymap.set('n', '<leader>?', M.open, { desc = 'Keyboard shortcuts (full list)' })
vim.keymap.set('n', '<leader>fk', M.open, { desc = '[F]ind [K]eymaps (full list)' })

return M
