-- made for nvim v0.12.6
-- TODO: fix => Undefined global `vim`. (warning)
vim.opt.fileencoding = "utf-8"

vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2

vim.opt.number = true
vim.opt.cursorline = true

vim.api.nvim_set_hl(0, "CursorLineNr", {
  fg = "#676767",
  bold = true
})

-- vim.cmd('syntax off')
vim.cmd('colorscheme roze')

vim.opt.termguicolors = true
vim.opt.redrawtime = 5000
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99

vim.diagnostic.config({
  virtual_text = true,
})

require("config.lazy")

vim.keymap.set("n", "<M-Left>", "<C-o>", { desc = "Jump backward" })
vim.keymap.set("n", "<M-Right>", "<C-i>", { desc = "Jump forward" })

vim.keymap.set("n", "gf", function()
  if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/definition" }) > 0 then
    vim.lsp.buf.definition()
  else
    vim.cmd("normal! gd")
  end
end, { desc = "Go to symbol definition" })
vim.keymap.set("n", "<leader>gf", "gf", { desc = "Open file under cursor" })

vim.keymap.set("n", "<leader>tt", function()
  vim.cmd.terminal()
  vim.cmd.startinsert()
end, { desc = "Open shell in current window" })

local function apply_termux_colors(buf)
  local path = vim.fn.expand("~/.termux/colors.properties")
  if vim.fn.filereadable(path) == 0 then return end

  local colors = {}
  for _, line in ipairs(vim.fn.readfile(path)) do
    local key, value = line:match("^%s*(%w+)%s*[:=]%s*(#%x%x%x%x%x%x)")
    if key then colors[key] = value end
  end
  for i = 0, 15 do
    vim.b[buf]["terminal_color_" .. i] = colors["color" .. i]
  end
  vim.api.nvim_set_hl(0, "TermuxNormal", { fg = colors.foreground, bg = colors.background })
  vim.opt_local.winhighlight:append({ Normal = "TermuxNormal", NormalNC = "TermuxNormal" })
  vim.opt_local.cursorline = false
end

vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("UserTerminalKeys", { clear = true }),
  callback = function(event)
    apply_termux_colors(event.buf)
    vim.keymap.set({ "t", "n" }, "<M-q>", function()
      local previous = vim.fn.bufnr("#")
      if previous > 0 and previous ~= event.buf and vim.api.nvim_buf_is_valid(previous) then
        vim.api.nvim_win_set_buf(0, previous)
      end
      if vim.api.nvim_buf_is_valid(event.buf) then
        vim.api.nvim_buf_delete(event.buf, { force = true })
      end
    end, { buffer = event.buf, desc = "Stop terminal and return to previous buffer" })
  end,
})

-- Expand only a leading :! so :w!, range filters and searches still work.
vim.keymap.set("c", "!", function()
  if vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "" then
    return "terminal "
  end
  return "!"
end, { expr = true, desc = "Run :! commands in the current window's terminal" })

-- native clipboard support
-- vim.opt.clipboard = "unnamedplus"

-- auto-load builtin lsp (requires nvim 0.12+)
local lsp_dir = vim.fn.stdpath("config") .. "/lua/lsp"

if vim.uv.fs_stat(lsp_dir) then
  for name, ftype in vim.fs.dir(lsp_dir) do
    if ftype == "file" and name:sub(-4) == ".lua" and name ~= "init.lua" then
      local server = name:sub(1, -5)
      local config = require("lsp." .. server)

      if type(config) == "table" then
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
      end
    end
  end
end

-- enable inlay hints from builtin lsp (requires nvim 0.12+)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspInlayHints", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})

-- toggle inlay hints with <leader>th
vim.keymap.set("n", "<leader>th", function()
  local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
  vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = 0 })
end, { desc = "Toggle LSP Inlay Hints" })
