return {
  "romus204/tree-sitter-manager.nvim",
  dependencies = {},
  lazy = false,
  priority = 1000,
  config = function()
    require("tree-sitter-manager").setup({})

    vim.api.nvim_create_autocmd("BufWinEnter", {
      callback = function(args)
        local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
        if ok and parser and not vim.b[args.buf].ts_highlight_active then
          vim.b[args.buf].ts_highlight_active = true
          vim.cmd("redraw")
        end
      end,
    })
  end,
}
