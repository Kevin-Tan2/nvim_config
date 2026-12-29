-- General Vim Setup
vim.cmd [[ syntax on ]]

vim.o.ic = true
vim.o.rnu = true
vim.o.nu = true
vim.o.ic = true
vim.o.mouse = 'a'
vim.o.wrap = false

-- Ensure that page scroll starts when the cursor is 8 lines away from the edge
-- of the screen
vim.o.scrolloff = 8

vim.o.incsearch = true

vim.o.encoding = 'UTF-8'
vim.o.termguicolors = true

-- Centres the cursor the middle line when moving half a page


-- Configure Tab character
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4

-- SignColumn when text wrap happen
vim.o.scl = "auto:2"

if vim.fn.has('win32') then
    vim.o.fixeol = false
end


-- Set a text width auto wrap
vim.o.textwidth = 80
vim.o.breakindent = true
vim.o.breakindentopt = "shift:4"
vim.o.linebreak = true

-- Set a softwrap
vim.opt.formatoptions:append('t')
vim.opt.formatoptions:remove('l')

-- Settings to ease of use for :find to search files within subdirectories 
-- Gives better auto complete suggestion
-- refer to https://dev.to/khalil_chermiti_096af98ea/neovim-grepping-and-file-search-without-plugins-3ned
--vim.opt.path:append("**")
--vim.opt.wildignore:append({
--    "*/node_modules/*",
--    "*/dist/*",
--    "*/build/*",
--    "*/target/*",
--    "*/.git/*",
--    "*/.venv/*",
--})
--vim.opt.wildmenu = true
--vim.opt.wildmode = "longest:full,full"

---- Following script are generated from Google Overview AI
--function _G.RgFind(cmdarg, _cmdcomplete)
--  local res = vim.system({
--    'rg',
--    '--no-config',
--    '--files',
--    '--color=never',
--    '--hidden',
--    '--glob', '!.git/*',
--    '--glob', '!build/*',
--  }, {
--    text = true,
--    cwd = vim.uv.cwd(),
--  }):wait()
--
--  -- Temporarily notify if rg still emits an error
--  if res.code ~= 0 and res.stderr ~= '' then
--    vim.notify(res.stderr, vim.log.levels.WARN)
--  end
--
--  if not res.stdout or res.stdout == '' then
--    return {}
--  end
--
--  local fnames = vim.split(res.stdout, '\n', { trimempty = true })
--
--  if cmdarg == '' then
--    return fnames
--  end
--
--  return vim.fn.matchfuzzy(fnames, cmdarg)
--end
--
--vim.o.findfunc = 'v:lua.RgFind'



require("config.basic-settings.maps")
