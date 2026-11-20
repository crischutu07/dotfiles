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

