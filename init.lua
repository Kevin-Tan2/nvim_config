require("config.basic-settings")
require("config.ftdetect")
require("plugins")

-- Must be called after plugins
require("config.lsp")

vim.cmd.colorscheme("retrobox")

--vim.cmd [[
--
--"highlight Normal guibg=none
--"highlight Normal guibg='#1A191E'
--"highlight NonText guibg=none
--"highlight Normal ctermbg=none
--"highlight NonText ctermbg=none
--
--]]
--

vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function()
    -- Enable Tree-sitter highlighting safely for any installed parser
    if pcall(vim.treesitter.start) then
      -- Optional: Enable Tree-sitter folds
      -- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      -- vim.wo[0][0].foldmethod = 'expr'

      -- Optional: Enable Tree-sitter indentation (requires nvim-treesitter)
      -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

