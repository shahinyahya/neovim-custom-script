-- Render Markdown (READMEs, notes, docs) nicely inside the buffer:
-- headings, tables, code blocks, checkboxes, links.
-- Turns on automatically in Markdown files; `:RenderMarkdown toggle` switches to raw text.
return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
  ft = { 'markdown' },
  opts = {},
}
