---@type vim.lsp.Config
return {
    cmd = { "json-lsp" },
    filetypes = { "json", "jsonc" },
    root_markers = { ".git" },
    --- @param client vim.lsp.Client
    on_init = function(client)
        local schemas = nvim.file.read(nvim.file.xdg_config("schemas.json"))

        if schemas ~= nil then
            local settings = client.config.settings --[[@as table]]
            settings.json.schemas = require("schemastore").json.schemas({
                extra = vim.json.decode(schemas),
            })

            client:notify("workspace/didChangeConfiguration", { settings = settings })
        end
    end,
    ---@param client vim.lsp.Client
    on_attach = function(client, bufnr)
        if client:supports_method("workspace/executeCommand") then
            keys.map("grs", function()
                client:exec_cmd({ title = "Sort JSON", command = "json.sort", arguments = { vim.uri_from_bufnr(bufnr) } }, { bufnr = bufnr })
            end, "Sort JSON keys", "n", { buffer = bufnr })
        end
    end,
    override = function(config)
        return require("schema-companion").setup_client(
            require("schema-companion").adapters.jsonls.setup({
                sources = {
                    require("schema-companion").sources.lsp.setup(),
                    require("schema-companion").sources.none.setup(),
                },
            }),
            config
        )
    end,
    settings = {
        json = {},
    },
}
