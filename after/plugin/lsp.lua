-- nvim-cmp setup
local ok, cmp = pcall(require, 'cmp')
if not ok then return end

local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<C-o>'] = cmp.mapping.confirm({ select = true }),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<C-j>'] = cmp.mapping(function(fallback)
      local luasnip_ok, luasnip = pcall(require, 'luasnip')
      if luasnip_ok and luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<C-k>'] = cmp.mapping(function(fallback)
      local luasnip_ok, luasnip = pcall(require, 'luasnip')
      if luasnip_ok and luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
    { name = 'path' },
  }, {
    { name = 'buffer' },
    { name = 'emoji' },
  }),
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
      ellipsis_char = '...',
    }),
  },
})

-- Cmp window: transparent background
vim.api.nvim_set_hl(0, 'Pmenu',     { bg = 'NONE' })
vim.api.nvim_set_hl(0, 'PmenuSel',  { bg = '#44475a' })
vim.api.nvim_set_hl(0, 'PmenuSbar', { bg = 'NONE' })
vim.api.nvim_set_hl(0, 'PmenuThumb',{ bg = '#6272a4' })

-- /cmdline completion
cmp.setup.cmdline('/', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = 'buffer' } },
})
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' },
  }, {
    { name = 'cmdline' },
  }),
})

-- LSP capabilities for nvim-cmp
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Mason: instala servidores LSP
require('mason').setup()
local mason_lspconfig_ok, mason_lspconfig = pcall(require, 'mason-lspconfig')
if mason_lspconfig_ok then
  mason_lspconfig.setup({
    ensure_installed = {
      'lua_ls',       -- Lua
      'pyright',      -- Python
      'vimls',        -- VimL
      'ts_ls',        -- TypeScript / JavaScript
    },
    automatic_installation = true,
  })
end

local lspconfig_ok, lspconfig = pcall(require, 'lspconfig')
local home_path = os.getenv("HOME")

if lspconfig_ok then
  -- Maxima LSP (custom server)
  local configs = require('lspconfig.configs')
  configs['maxima'] = {
    default_config = {
      cmd = { home_path .. '/.local/bin/maxima-lsp' },
      filetypes = { 'maxima', 'mac', 'max', 'mx' },
      root_dir = lspconfig.util.root_pattern('.git', '*.asd'),
      single_file_support = true,
      settings = {},
    },
  }
  lspconfig.maxima.setup{ capabilities = capabilities }

  configs.octave = {
      default_config = {
          cmd = { 'octave-lsp' },
          filetypes = { 'octave', 'matlab' },
          single_file_support = true,
          root_dir = function(fname)
              local found = vim.fs.find(
                  { '.git', 'DESCRIPTION', 'PKG_ADD' },
                  { path = fname, upward = true }
              )[1]
              if found then
                  return vim.fs.dirname(found)
              end
              return vim.fs.dirname(fname) -- lone file: still attach
          end,
      },
  }
  lspconfig.octave.setup({})
  lspconfig.clangd.setup{ capabilities = capabilities }
  lspconfig.ruby_lsp.setup{
    capabilities = capabilities,
    init_options = {
      formatter = 'auto',
    },
  }
  lspconfig.ts_ls.setup{
      init_options = {
          plugins = {
              {
                  name = "@vue/typescript-plugin",
                  location = "/usr/local/lib/node_modules/@vue/typescript-plugin",
                  languages = {"javascript", "typescript", "vue"},
              },
          },
      },
      filetypes = {
          "javascript",
          "typescript",
          "vue",
      },
  }

  lspconfig.astro.setup{}

  -- Lua
  lspconfig.lua_ls.setup{
    capabilities = capabilities,
    settings = {
      Lua = {
        diagnostics = { globals = { 'vim' } },
        workspace = { library = vim.api.nvim_get_runtime_file('', true) },
      },
    },
  }

  -- Python
  lspconfig.pyright.setup{
    capabilities = capabilities,
    settings = {
      pyright = {
        disableInlayHints = true,
        inlayHints = {
          variableTypes = false,
          parameterNames = false,
          functionReturnTypes = false,
        },
      },
      python = {
        analysis = {
          typeCheckingMode = 'basic',
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
        },
      },
    },
  }

  -- rust analyzer
  lspconfig.rust_analyzer.setup {
      settings = {
          ['rust-analyzer'] = {
              diagnostics = {
                  enable = false
              }
          }
      }
  }

  -- VimL
  lspconfig.vimls.setup{ capabilities = capabilities }

  -- TypeScript / JavaScript
  lspconfig.ts_ls.setup{
    capabilities = capabilities,
    settings = {
      typescript = {
        inlayHints = {
          includeInlayParameterNameHints = 'none',
          includeInlayFunctionParameterTypeHints = false,
          includeInlayVariableTypeHints = false,
          includeInlayPropertyDeclarationTypeHints = false,
          includeInlayFunctionLikeReturnTypeHints = false,
          includeInlayEnumMemberValueHints = false,
        },
      },
      javascript = {
        inlayHints = {
          includeInlayParameterNameHints = 'none',
          includeInlayFunctionParameterTypeHints = false,
          includeInlayVariableTypeHints = false,
          includeInlayPropertyDeclarationTypeHints = false,
          includeInlayFunctionLikeReturnTypeHints = false,
          includeInlayEnumMemberValueHints = false,
        },
      },
    },
  }
end

-- LSP attach handler (keybindings shared by all LSP clients)
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(args)
    local buf = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end

    vim.bo[buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

    local opts = { buffer = buf, silent = true, nowait = true }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gy', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>a', vim.lsp.buf.code_action, opts)
    vim.keymap.set('x', '<leader>a', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>ac', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>qf', function()
      vim.lsp.buf.code_action({
        context = { only = { 'quickfix' }, diagnostics = vim.diagnostic.get(buf) },
      })
    end, opts)
    vim.keymap.set('n', '<leader>re', function()
      vim.lsp.buf.code_action({ context = { only = { 'refactor' } } })
    end, opts)
    vim.keymap.set('x', '<leader>r', function()
      vim.lsp.buf.code_action({ context = { only = { 'refactor' } } })
    end, opts)
    vim.keymap.set('n', '<leader>r', function()
      vim.lsp.buf.code_action({ context = { only = { 'refactor' } } })
    end, opts)
    if vim.lsp.buf.code_lens_action then
      vim.keymap.set('n', '<leader>cl', vim.lsp.buf.code_lens_action, opts)
    end
    vim.keymap.set('n', '<leader>fm', function()
      vim.lsp.buf.format({ async = true })
    end, opts)

    if client.server_capabilities.documentHighlightProvider then
      local group = vim.api.nvim_create_augroup('LspHighlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = buf,
        group = group,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = buf,
        group = group,
        callback = vim.lsp.buf.clear_references,
      })
    end
  end,
})

-- Commands
vim.api.nvim_create_user_command('Format', function()
  vim.lsp.buf.format({ async = true })
end, {})
