---@type zpack.Spec
return {
    ---@module 'resession'
    "stevearc/resession.nvim",
    config = function(_, opts)
        local resession = require("resession")

        resession.setup(opts)

        resession.add_hook("post_load", function()
            -- Loading closes ui2's windows; reopen them now, since resession's final `:edit` can make ui2 reopen them mid buffer-unload (E1159).
            require("vim._core.ui2").check_targets()

            --
            -- Loop over all available buffer and attach to `help` buffers
            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                --
                if vim.bo[buf].ft == "help" then
                    require("helpview").actions.attach(buf)
                end
            end
        end)
    end,
    init = function()
        --
        ---@return string
        local root = function()
            return Snacks.git.get_root() or nvim.file.cwd()
        end

        nvim.command("SessionLoad", function()
            local resession = require("resession")

            if vim.tbl_isempty(resession.list()) then
                vim.notify("No saved sessions", vim.log.levels.WARN)
            end

            local ok, _ = pcall(resession.load, root(), { silence_errors = false })

            if not ok then
                vim.notify("No session to restore!")
                Snacks.picker.explorer()
            end
        end, { desc = "Session Load" })

        ev.on(ev.VimLeavePre, function()
            -- An instance launched by git for a commit/rebase message would overwrite the project's session.
            local arg = vim.fn.argv(0) --[[@as string]]

            if arg ~= "" and vim.tbl_contains({ "gitcommit", "gitrebase" }, vim.filetype.match({ filename = arg })) then
                return
            end

            local name = root()
            require("resession").save(name, { notify = false })
        end, {
            desc = "Save session on exit.",
        })

        ev.on(ev.SessionWritePre, function()
            vim.g.TablineOrder = vim.json.encode(require("lib.tabline").snapshot())
        end, {
            desc = "Save tabline order before :mksession.",
        })

        ev.on(ev.SessionLoadPost, function()
            if type(vim.g.TablineOrder) == "string" then
                local ok, order = pcall(vim.json.decode, vim.g.TablineOrder)
                vim.g.TablineOrder = nil

                if ok and type(order) == "table" then
                    require("lib.tabline").set_order(order)
                end
            end
        end, {
            desc = "Restore tabline order after session load.",
        })
    end,
    opts = {
        buf_filter = function(bufnr)
            local buftype = vim.bo[bufnr].buftype
            local ignored = defaults.ignored

            if buftype ~= "" and buftype ~= "acwrite" then
                return false
            end

            if vim.tbl_contains(ignored.buffer_types, buftype) or vim.tbl_contains(ignored.file_types, vim.bo[bufnr].filetype) then
                return false
            end

            local cwd = nvim.file.cwd()

            for _, pattern in ipairs(ignored.paths) do
                if cwd:find(nvim.file.escape_pattern(tostring(vim.fn.expand(pattern)))) then
                    return false
                end
            end

            -- Don't save buffers that are currently readonly - avoids persisting transient readonly state.
            if vim.bo[bufnr].readonly then
                return false
            end

            return vim.bo[bufnr].buflisted
        end,
        extensions = {
            tabline = {},
        },
    },
    priority = 100, -- Load before the dashboard.
}
