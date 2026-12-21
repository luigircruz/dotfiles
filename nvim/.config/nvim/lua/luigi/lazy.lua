local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable', -- latest stable release
    lazypath,
  }
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  { import = 'luigi.plugins' },
}, {
  -- Neovim 0.11 needs older treesitter plugins, so it keeps its own pinned versions
  lockfile = vim.fn.stdpath 'config' .. (vim.fn.has 'nvim-0.12' == 1 and '/lazy-lock.json' or '/lazy-lock-nvim-0.11.json'),
  checker = {
    enabled = true,
    notify = false,
  },
  change_detection = {
    notify = false,
  },
})
