local parsers = {
    "bash",
    "caddy",
    "css",
    "editorconfig",
    "fish",
    "git_config",
    "gitignore",
    "git_rebase",
    "go",
    "gotmpl",
    "html",
    "ini",
    "javascript",
    "jinja",
    "json",
    "just",
    "lini",
    "nix",
    "objc",
    "pkl",
    "python",
    "regex",
    "rust",
    "swift",
    "toml",
    "typescript",
    "yaml",
}

-- https://github.com/gbprod/tree-sitter-gitcommit/issues/88
if vim.env.HOSTNAME ~= "zap" then
    table.insert(parsers, "gitcommit")
end

---@type zpack.Spec[]
return {
    {
        "romus204/tree-sitter-manager.nvim",
        config = function()
            require("tree-sitter-manager").setup({
                auto_install = true,
                border = defaults.ui.border.name,
                ensure_installed = parsers,
                languages = {
                    lini = {
                        install_info = {
                            url = "https://github.com/monfa-red/lini",
                            location = "editors/zed/tree-sitter-lini",
                        },
                    },
                },
                min_width = 120,
                noauto_install = {
                    "diff",
                    "lua",
                    "markdown",
                    "markdown_inline",
                    "query",
                    "vim",
                    "vimdoc",
                },
            })

            -- Template queries inject the filetype under the template extension: `foo.yaml.j2` gets yaml.
            vim.treesitter.query.add_directive("inject-underlying-filetype!", function(_, _, source, _, metadata)
                if type(source) ~= "number" then
                    return
                end

                local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(source), ":r")
                -- Shell detection returns nothing while `did_filetype()` is set, which holds during the first parse.
                local ft = vim.filetype.match({ filename = name }) or vim.fn.fnamemodify(name, ":e")
                local lang = ft ~= "" and vim.treesitter.language.get_lang(ft)

                if lang and vim.treesitter.language.add(lang) then
                    metadata["injection.language"] = lang
                end
            end, { force = true })

            -- vim.highlight.priorities.semantic_tokens = 100
            -- vim.highlight.priorities.treesitter = 125
        end,
        lazy = false,
        keys = {
            { "<leader>i", vim.cmd.Inspect, desc = "Inspect Position" },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        event = ev.LazyFile,
        init = function()
            vim.g.no_plugin_maps = true
        end,
    },
    {
        "dsully/treesitter-jump.nvim",
        config = function()
            keys.map("%", require("treesitter-jump").jump)
        end,
        ft = {
            "lua",
            "python",
        },
    },
}
