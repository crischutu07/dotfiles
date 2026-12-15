-- lsp installer and manager plugin thing
return {
    "mason-org/mason.nvim",
    opts = {
        registries = { "lua:mason-local", "github:mason-org/mason-registry" },
    }
}
