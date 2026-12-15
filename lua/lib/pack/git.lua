local plugins = require("lib.pack.plugins")
local render = require("lib.pack.render")
local state = require("lib.pack.state")
local window = require("lib.pack.window")

local M = {}

---@return string[]
local function split_lines(text)
    local lines = {}

    for line in (text or ""):gmatch("[^\n]+") do
        lines[#lines + 1] = line
    end

    return lines
end

local function load_commits(plugin, check_id)
    local name = plugin.spec.name
    state.commits[name] = nil

    vim.system({
        "git",
        "-C",
        plugin.path,
        "log",
        "--format=%h%x09%s%x09%cr",
        plugin.rev .. ".." .. plugin.rev_to,
    }, { text = true }, function(result)
        vim.schedule(function()
            if state.check_id ~= check_id or not window.valid_buffer() then
                return
            end

            state.commits[name] = result.code == 0 and split_lines(result.stdout) or {}

            render.render()
        end)
    end)
end

local function finish_refresh(check_id, failures)
    if state.check_id ~= check_id or not window.valid_buffer() then
        return
    end

    render.stop_check_animation()
    state.checking = false
    state.status = failures > 0 and ("ready, %d fetch failed"):format(failures) or "ready"
    render.render()
end

local function refresh_local()
    vim.schedule(function()
        local ok, plugins_or_err = pcall(vim.pack.get, nil, { offline = true } --[[@as vim.pack.keyset.get]])

        if not ok then
            state.status = tostring(plugins_or_err)
            render.render()
            return
        end

        state.commits = {}
        plugins.set_plugins(plugins_or_err)
        state.status = "ready"
        render.render()

        for _, plugin in ipairs(state.pending) do
            load_commits(plugin, state.check_id)
        end
    end)
end

---@param names string[]
local function refresh_names(names)
    for _, name in ipairs(names) do
        state.commits[name] = nil

        local ok, plugin_data = pcall(vim.pack.get, { name }, { offline = true } --[[@as vim.pack.keyset.get]])

        if ok and plugin_data[1] then
            local fresh = plugin_data[1] --[[@as PackInterfacePlugin]]
            plugins.replace_plugin(fresh)

            if plugins.is_pending(fresh) then
                load_commits(fresh, state.check_id)
            end
        end
    end

    state.status = "ready"
    render.render()
end

local function refresh_fetch_async()
    if state.checking then
        return
    end

    state.checking = true
    state.status = "fetching remotes"
    state.check_id = state.check_id + 1
    local check_id = state.check_id
    local total = #state.plugins
    local remaining = total
    local failures = 0
    state.commits = {}

    render.start_check_animation()
    render.render()

    if total == 0 then
        finish_refresh(check_id, failures)
        return
    end

    for _, plugin in ipairs(state.plugins) do
        local name = plugin.spec.name

        vim.system({
            "git",
            "-C",
            plugin.path,
            "fetch",
            "--quiet",
            "--tags",
            "--force",
            "--recurse-submodules=yes",
            "origin",
        }, {}, function(fetch_result)
            vim.schedule(function()
                if not window.valid_buffer() then
                    return
                end

                if fetch_result.code ~= 0 then
                    failures = failures + 1
                else
                    local ok, plugin_data = pcall(vim.pack.get, { name }, { offline = true } --[[@as vim.pack.keyset.get]])

                    if ok and plugin_data[1] then
                        local fresh = plugin_data[1] --[[@as PackInterfacePlugin]]
                        plugins.replace_plugin(fresh)

                        if plugins.is_pending(fresh) then
                            load_commits(fresh, check_id)
                        end
                    else
                        failures = failures + 1
                    end
                end

                remaining = remaining - 1
                state.status = ("fetching remotes %d/%d"):format(total - remaining, total)
                render.render()

                if remaining == 0 then
                    finish_refresh(check_id, failures)
                end
            end)
        end)
    end
end

---@param fetch boolean Whether to fetch remotes (true) or read local state (false).
function M.refresh(fetch)
    if fetch then
        refresh_fetch_async()
    else
        refresh_local()
    end
end

---Re-read local state for the named plugins, leaving the other plugins untouched.
---@param names string[]
function M.refresh_names(names)
    refresh_names(names)
end

return M
