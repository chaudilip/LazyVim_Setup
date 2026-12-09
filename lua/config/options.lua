vim.g.mapleader = " "

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.number = true

vim.opt.title = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.backup = false
vim.opt.showcmd = true
vim.opt.cmdheight = 1
vim.opt.laststatus = 3
vim.opt.expandtab = true
vim.opt.scrolloff = 10
vim.opt.clipboard = "unnamedplus"
vim.opt.shell = "powershell.exe"
vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
vim.opt.backupskip = { "/tmp/*", "/private/tmp/*" }
vim.opt.inccommand = "split"
vim.opt.ignorecase = true -- Case insensitive searching UNLESS /C or capital in search
vim.opt.smarttab = true
vim.opt.breakindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false -- No Wrap lines
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" }) -- Finding files - Search down into subfolders
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.splitbelow = true -- Put new windows below current
vim.opt.splitright = true -- Put new windows right of current
vim.opt.splitkeep = "cursor"
vim.opt.mouse = "a"

-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- Add asterisks in block comments
vim.opt.formatoptions:append({ "r" })

vim.cmd([[au BufNewFile,BufRead *.astro setf astro]])
vim.cmd([[au BufNewFile,BufRead Podfile setf ruby]])

if vim.fn.has("nvim-0.8") == 1 then
  vim.opt.cmdheight = 0
end

-- File types
vim.filetype.add({
  extension = {
    mdx = "mdx",
  },
})

vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "blink.cmp"

-- Windows: the legacy C:\MinGW\bin (GCC 6.3.0, 2016) sits ahead of newer toolchains
-- in the machine PATH and cannot build current treesitter parsers. nvim-treesitter
-- main compiles via the Rust `cc` crate, which honours $CC, so point it at the
-- newest gcc we have. Scoped to Neovim only -- the system PATH is untouched.
if vim.fn.has("win32") == 1 then
  for _, cc in ipairs({
    vim.fn.expand("~/scoop/apps/mingw/current/bin/gcc.exe"),
    vim.fn.expand("~/scoop/apps/gcc/current/bin/gcc.exe"),
  }) do
    if vim.fn.executable(cc) == 1 then
      vim.env.CC = cc
      break
    end
  end
end

-- Inlay hints: core's decoration provider writes each hint's column straight to
-- nvim_buf_set_extmark with no bounds check, so a hint cached against an older
-- buffer version (common with several LSP clients on one buffer -- one client's
-- reply bumps the version while another's hints go stale) throws
--   Decoration provider "win" (ns=nvim.lsp.inlayhint): Invalid 'col': out of range
-- on every redraw. Upstream: neovim/neovim#39772, #36318 -- still unfixed on
-- master as of 0.12.5. Swallow it for that namespace only; a stale hint is simply
-- not drawn, and the next LSP reply redraws it correctly.
do
  local inlay_ns = vim.api.nvim_create_namespace("nvim.lsp.inlayhint")
  local set_extmark = vim.api.nvim_buf_set_extmark
  vim.api.nvim_buf_set_extmark = function(buf, ns, lnum, col, opts)
    if ns ~= inlay_ns then
      return set_extmark(buf, ns, lnum, col, opts)
    end
    local ok, mark = pcall(set_extmark, buf, ns, lnum, col, opts)
    return ok and mark or nil
  end
end
