-- Shows formatted markdown inside the file, with the raw text on the cursor's line
return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
  ft = 'markdown',
  keys = {
    { '<leader>mp', '<cmd>RenderMarkdown toggle<cr>', ft = 'markdown', desc = 'Toggle markdown preview' },
  },
  opts = {},
}
