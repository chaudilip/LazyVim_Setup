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
-- Prefer PowerShell 7. A Windows PowerShell 5.1 child of pwsh inherits pwsh's
-- PSModulePath, so :terminal would load PowerShell 7's modules into a 5.1 session
-- and break on them (Terminal-Icons 0.11.0 -> "Import-PowerShellDataFile is not
-- recognized").
if vim.fn.has("win32") == 1 then
  local pwsh = "powershell.exe"
  if vim.fn.executable("pwsh") == 1 then
    pwsh = "pwsh"
  else
    -- A Store/MSIX PowerShell 7 is on PATH only through its app-execution
    -- alias, a 0-byte reparse point that executable() and jobstart() both
    -- reject ("is not executable"). Resolve it to the real exe under
    -- Program Files\WindowsApps; readlink tracks Store version bumps, and
    -- that folder cannot be globbed (ACL-locked).
    local alias = vim.fn.expand("~/AppData/Local/Microsoft/WindowsApps/pwsh.exe")
    local real = vim.uv.fs_readlink(alias)
    if real and vim.fn.executable(real) == 1 then
      -- 'shell' is split on whitespace (by :terminal, system() and Snacks'
      -- parser alike), so a path under "Program Files" must be quoted.
      pwsh = real:find("%s") and ('"' .. real .. '"') or real
    end
  end
  vim.opt.shell = pwsh
  vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
  vim.opt.shellquote = ""
  vim.opt.shellxquote = ""
end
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
