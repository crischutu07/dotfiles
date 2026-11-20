-- auto closes bracket plugin thing
return {
  "echasnovski/mini.pairs",
  event = "VeryLazy",
  version = false,
  config = function()
    require("mini.pairs").setup({})
  end,
}
