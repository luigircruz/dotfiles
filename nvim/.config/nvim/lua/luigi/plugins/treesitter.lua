-- Highlight, edit, and navigate code
-- nvim-treesitter was rewritten for Neovim 0.12+ on its `main` branch, and 0.11 only works with the
-- frozen `master` branch. Once every machine runs 0.12+, delete `legacy` and lazy-lock-nvim-0.11.json.
local languages = {
  'lua',
  'python',
  'javascript',
  'typescript',
  'vimdoc',
  'vim',
  'regex',
  'terraform',
  'sql',
  'dockerfile',
  'toml',
  'json',
  'java',
  'groovy',
  'go',
  'gitignore',
  'graphql',
  'yaml',
  'make',
  'cmake',
  'markdown',
  'markdown_inline',
  'bash',
  'tsx',
  'css',
  'html',
}

local function add_filetypes()
  vim.filetype.add { extension = { tf = 'terraform' } }
  vim.filetype.add { extension = { tfvars = 'terraform' } }
  vim.filetype.add { extension = { pipeline = 'groovy' } }
  vim.filetype.add { extension = { multibranch = 'groovy' } }
end

-- Neovim 0.11
local legacy = {
  'nvim-treesitter/nvim-treesitter',
  branch = 'master',
  build = ':TSUpdate',
  dependencies = {
    { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'master' },
  },
  config = function()
    require('nvim-treesitter.configs').setup {
      -- Add languages to be installed here that you want installed for treesitter
      ensure_installed = languages,

      -- Autoinstall languages that are not installed
      auto_install = true,

      highlight = { enable = true },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = '<c-space>',
          node_incremental = '<c-space>',
          scope_incremental = '<c-s>',
          node_decremental = '<M-space>',
        },
      },
      textobjects = {
        select = {
          enable = true,
          lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
          keymaps = {
            -- You can use the capture groups defined in textobjects.scm
            ['aa'] = '@parameter.outer',
            ['ia'] = '@parameter.inner',
            ['af'] = '@function.outer',
            ['if'] = '@function.inner',
            ['ac'] = '@class.outer',
            ['ic'] = '@class.inner',
          },
        },
        move = {
          enable = true,
          set_jumps = true, -- whether to set jumps in the jumplist
          goto_next_start = {
            [']m'] = '@function.outer',
            [']]'] = '@class.outer',
          },
          goto_next_end = {
            [']M'] = '@function.outer',
            [']['] = '@class.outer',
          },
          goto_previous_start = {
            ['[m'] = '@function.outer',
            ['[['] = '@class.outer',
          },
          goto_previous_end = {
            ['[M'] = '@function.outer',
            ['[]'] = '@class.outer',
          },
        },
        swap = {
          enable = true,
          swap_next = {
            ['<leader>a'] = '@parameter.inner',
          },
          swap_previous = {
            ['<leader>A'] = '@parameter.inner',
          },
        },
      },
    }

    -- Register additional file extensions
    add_filetypes()
  end,
}

-- Neovim 0.12+
local modern = {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  dependencies = {
    {
      'nvim-treesitter/nvim-treesitter-textobjects',
      branch = 'main',
      init = function()
        -- Built-in filetype mappings such as ]] and [m would override the ones below
        vim.g.no_plugin_maps = true
      end,
    },
  },
  config = function()
    add_filetypes()

    local ts = require 'nvim-treesitter'
    if not ts.install then
      vim.notify('nvim-treesitter is still on its old branch. Run :Lazy restore, then restart Neovim.', vim.log.levels.WARN)
      return
    end
    ts.install(languages)

    local function enable(buf, lang)
      if not (vim.api.nvim_buf_is_valid(buf) and vim.treesitter.language.add(lang)) then
        return
      end
      -- Starting treesitter turns off the built-in highlighting, so only do it when there are colours to show
      if vim.treesitter.query.get(lang, 'highlights') then
        vim.treesitter.start(buf, lang)
      end
      if vim.treesitter.query.get(lang, 'indents') then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    -- Turn on highlighting and indentation, installing the parser first if it's missing
    local available = {}
    for _, lang in ipairs(ts.get_available()) do
      available[lang] = true
    end
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-enable', { clear = true }),
      callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)
        if not lang then
          return
        end
        -- Only count parsers nvim-treesitter installed, because others may not match its queries
        if available[lang] and not vim.list_contains(ts.get_installed 'parsers', lang) then
          ts.install(lang):await(vim.schedule_wrap(function()
            enable(event.buf, lang)
          end))
        else
          enable(event.buf, lang)
        end
      end,
    })

    local selection = require 'luigi.ts-selection'
    vim.keymap.set('n', '<c-space>', selection.init, { desc = 'Start treesitter selection' })
    vim.keymap.set('x', '<c-space>', selection.node_incremental, { desc = 'Grow selection to the next node' })
    vim.keymap.set('x', '<c-s>', selection.scope_incremental, { desc = 'Grow selection to the next scope' })
    vim.keymap.set('x', '<M-space>', selection.node_decremental, { desc = 'Shrink selection' })

    require('nvim-treesitter-textobjects').setup {
      select = { lookahead = true }, -- Automatically jump forward to textobj, similar to targets.vim
      move = { set_jumps = true }, -- whether to set jumps in the jumplist
    }

    local function map(modes, module, action, keymaps)
      for key, query in pairs(keymaps) do
        vim.keymap.set(modes, key, function()
          require('nvim-treesitter-textobjects.' .. module)[action](query, 'textobjects')
        end, { desc = action .. ' ' .. query })
      end
    end
    map({ 'x', 'o' }, 'select', 'select_textobject', {
      ['aa'] = '@parameter.outer',
      ['ia'] = '@parameter.inner',
      ['af'] = '@function.outer',
      ['if'] = '@function.inner',
      ['ac'] = '@class.outer',
      ['ic'] = '@class.inner',
    })
    local nxo = { 'n', 'x', 'o' }
    map(nxo, 'move', 'goto_next_start', { [']m'] = '@function.outer', [']]'] = '@class.outer' })
    map(nxo, 'move', 'goto_next_end', { [']M'] = '@function.outer', [']['] = '@class.outer' })
    map(nxo, 'move', 'goto_previous_start', { ['[m'] = '@function.outer', ['[['] = '@class.outer' })
    map(nxo, 'move', 'goto_previous_end', { ['[M'] = '@function.outer', ['[]'] = '@class.outer' })
    map('n', 'swap', 'swap_next', { ['<leader>a'] = '@parameter.inner' })
    map('n', 'swap', 'swap_previous', { ['<leader>A'] = '@parameter.inner' })
  end,
}

return vim.fn.has 'nvim-0.12' == 1 and modern or legacy
