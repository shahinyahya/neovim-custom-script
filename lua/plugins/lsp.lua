-- LSP configuration (Neovim 0.11+ native `vim.lsp.config` API + mason-lspconfig v2)
--
-- Servers are installed by Mason and enabled automatically by mason-lspconfig.
-- Language toolchains that aren't on your machine (Go, PHP, Zig...) are skipped
-- so Mason doesn't spam install failures. Install the toolchain, restart Neovim,
-- and the matching server is picked up.

local has = function(bin)
  return vim.fn.executable(bin) == 1
end

-- [[ Server settings ]] ------------------------------------------------------
-- Keys are lspconfig server names. Values are merged into the default config
-- shipped by nvim-lspconfig (see `:help lspconfig-all`).
local servers = {
  -- Lua / Neovim
  lua_ls = {
    settings = {
      Lua = {
        completion = { callSnippet = 'Replace' },
        diagnostics = { disable = { 'missing-fields' } },
      },
    },
  },

  -- Frontend
  ts_ls = {
    -- `@vue/typescript-plugin` gives full TypeScript support inside .vue files (Vue "hybrid mode")
    init_options = {
      plugins = {
        {
          name = '@vue/typescript-plugin',
          location = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
          languages = { 'vue' },
          configNamespace = 'typescript',
        },
      },
    },
    filetypes = { 'javascript', 'javascriptreact', 'javascript.jsx', 'typescript', 'typescriptreact', 'typescript.tsx', 'vue' },
    settings = {
      typescript = {
        inlayHints = {
          includeInlayParameterNameHints = 'literals',
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayVariableTypeHints = false,
        },
      },
      javascript = {
        inlayHints = {
          includeInlayParameterNameHints = 'literals',
          includeInlayFunctionLikeReturnTypeHints = true,
        },
      },
    },
  },
  eslint = {}, -- ESLint as an LSP: diagnostics + `:LspEslintFixAll`
  html = {
    filetypes = { 'html', 'blade' },
    settings = {
      html = {
        format = { templating = true, wrapLineLength = 120, wrapAttributes = 'auto' },
        hover = { documentation = true, references = true },
      },
    },
  },
  cssls = {},
  tailwindcss = {}, -- only attaches in projects with a tailwind config
  emmet_language_server = {
    filetypes = {
      'astro', 'css', 'eruby', 'html', 'htmlangular', 'htmldjango', 'javascriptreact',
      'less', 'sass', 'scss', 'svelte', 'typescriptreact', 'vue', 'blade',
    },
  },
  jsonls = {
    settings = { json = { validate = { enable = true } } },
  },
  yamlls = {},
  vue_ls = {}, -- Vue 3 (works together with ts_ls above)
  svelte = {},
  astro = {},

  -- Backend / infra
  pyright = {},
  ruff = {}, -- Python linting + fast formatting/import sorting
  bashls = {},
  dockerls = {},
  docker_compose_language_service = {},
  taplo = {}, -- TOML
  clangd = {},
  -- rust_analyzer is managed by rustaceanvim (see plugins/rust-analyzer.lua). Do NOT add it here.
}

-- Toolchain-dependent servers: only installed when the language is present.
if has 'go' then
  servers.gopls = {
    settings = {
      gopls = {
        usePlaceholders = true,
        completeUnimported = true,
        analyses = { unusedparams = true },
        staticcheck = true,
        gofumpt = true,
      },
    },
  }
end
if has 'php' then
  servers.intelephense = {}
end
if has 'zig' then
  servers.zls = {}
end

-- Formatters / linters installed through Mason (used by conform.nvim / nvim-lint)
-- plus debug adapters (used by nvim-dap, see plugins/debug.lua)
local tools = { 'stylua', 'prettierd', 'shfmt', 'js-debug-adapter', 'blade-formatter' }
if has 'composer' then
  table.insert(tools, 'pint') -- Laravel's PHP formatter (a project's own vendor/bin/pint wins)
end
if has 'go' then
  vim.list_extend(tools, { 'goimports', 'gofumpt', 'delve' })
end

return {
  'neovim/nvim-lspconfig',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    { 'mason-org/mason.nvim', opts = { ui = { border = 'rounded' } } },
    'mason-org/mason-lspconfig.nvim',
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    { 'j-hui/fidget.nvim', opts = {} },
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    -- [[ Keymaps on attach ]]
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
      callback = function(event)
        local map = function(keys, func, desc, mode)
          vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
        end
        local tb = require 'telescope.builtin'

        map('gd', tb.lsp_definitions, '[G]oto [D]efinition')
        map('gr', tb.lsp_references, '[G]oto [R]eferences')
        map('gI', tb.lsp_implementations, '[G]oto [I]mplementation')
        map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
        map('<leader>D', tb.lsp_type_definitions, 'Type [D]efinition')
        map('<leader>ds', tb.lsp_document_symbols, '[D]ocument [S]ymbols')
        map('<leader>ws', tb.lsp_dynamic_workspace_symbols, '[W]orkspace [S]ymbols')
        map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })
        map('K', function()
          vim.lsp.buf.hover { border = 'rounded' }
        end, 'Hover documentation')
        map('<C-s>', function()
          vim.lsp.buf.signature_help { border = 'rounded' }
        end, 'Signature help', 'i')

        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if not client then
          return
        end

        -- Highlight references of the word under the cursor
        if client:supports_method('textDocument/documentHighlight', event.buf) then
          local hl_group = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            buffer = event.buf,
            group = hl_group,
            callback = vim.lsp.buf.document_highlight,
          })
          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
            buffer = event.buf,
            group = hl_group,
            callback = vim.lsp.buf.clear_references,
          })
          vim.api.nvim_create_autocmd('LspDetach', {
            group = vim.api.nvim_create_augroup('lsp-detach', { clear = true }),
            callback = function(event2)
              vim.lsp.buf.clear_references()
              vim.api.nvim_clear_autocmds { group = 'lsp-highlight', buffer = event2.buf }
            end,
          })
        end

        -- Toggle inlay hints (was <leader>th, which clashed with the horizontal terminal)
        if client:supports_method('textDocument/inlayHint', event.buf) then
          map('<leader>ti', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
          end, '[T]oggle [I]nlay hints')
        end

        -- Let ruff handle linting, pyright handles hover/types
        if client.name == 'ruff' then
          client.server_capabilities.hoverProvider = false
        end
      end,
    })

    -- [[ Diagnostics ]]
    vim.diagnostic.config {
      severity_sort = true,
      float = { border = 'rounded', source = 'if_many' },
      underline = { severity = vim.diagnostic.severity.ERROR },
      virtual_text = { source = 'if_many', spacing = 2 },
      signs = vim.g.have_nerd_font and {
        text = {
          [vim.diagnostic.severity.ERROR] = '󰅚 ',
          [vim.diagnostic.severity.WARN] = '󰀪 ',
          [vim.diagnostic.severity.INFO] = '󰋽 ',
          [vim.diagnostic.severity.HINT] = '󰌶 ',
        },
      } or {},
    }

    -- [[ Capabilities + per-server config ]]
    vim.lsp.config('*', {
      capabilities = require('cmp_nvim_lsp').default_capabilities(),
    })
    for name, cfg in pairs(servers) do
      vim.lsp.config(name, cfg)
    end

    -- [[ Install + enable ]]
    require('mason-tool-installer').setup { ensure_installed = tools }
    require('mason-lspconfig').setup {
      ensure_installed = vim.tbl_keys(servers),
      -- Enables every installed server via vim.lsp.enable(), except these:
      automatic_enable = { exclude = { 'rust_analyzer', 'stylua' } },
    }
  end,
}
