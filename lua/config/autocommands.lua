ev.on({ ev.BufEnter, ev.ModeChanged }, function()
    -- Equivalent to modicator but fast
    local mode_hl_groups = {
        [""] = "ModeVisual",
        v = "ModeVisual",
        V = "ModeVisual",
        ["\22"] = "ModeVisual",
        n = "ModeNormal",
        no = "ModeNormal",
        i = "ModeInsert",
        c = "ModeCommand",
        s = "ModeSelect",
        S = "ModeSelect",
        R = "ModeReplace",
        t = "ModeTerminal",
        nt = "ModeTerminal",
    }

    local mode = vim.api.nvim_get_mode().mode
    local mode_hl_group = mode_hl_groups[mode] or "ModeNormal"

    local hl = vim.api.nvim_get_hl(0, { name = mode_hl_group, link = false })

    vim.api.nvim_set_hl(0, "CursorLineNr", vim.tbl_extend("force", { bold = true }, hl))
end, {
    desc = "Set the current line's color based on the current mode",
})

-- Not a "ms/" mapping: ui2 does not draw a cmdline that a mapping opens until the first key is typed.
ev.on(ev.CmdlineEnter, function()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.api.nvim_buf_set_mark(0, "s", pos[1], pos[2], {})
end, {
    desc = "Set mark s before a search, to return with `s after several jumps",
    pattern = { "/", "?" },
})

ev.on(ev.QuitPre, function()
    if vim.bo.filetype ~= "qf" then
        vim.cmd.lclose({ mods = { silent = true } })
    end
end, {
    desc = "Automatically close corresponding loclist when quitting a window.",
    nested = true,
})

ev.on(ev.FileType, function()
    ---@type vim.keymap.set.Opts
    local join_opts = { expr = true }

    keys.map("J", function()
        --
        return vim.endswith(vim.api.nvim_get_current_line(), [[\]]) and "$xJ" or "J"
    end, "Remove trailing backslash when joining lines.", "n", join_opts)
end, {
    desc = "Keymap for removing backslashes when joining lines.",
    pattern = {
        "bash",
        "fish",
        "make",
        "sh",
        "zsh",
    },
})

ev.on(ev.FileType, function()
    vim.opt.formatoptions = {
        c = true, -- Auto-wrap comments using 'textwidth', inserting the current comment leader automatically.
        j = true, -- Where it makes sense, remove a comment leader when joining lines.
        l = true, -- Long lines are not broken in insert mode.
        n = true, -- When formatting text, recognize numbered lists.
        q = true, -- Allow formatting of comments with "gq".
    }

    --- Fold the output of vim.lsp config.
    if vim.bo.filetype ~= "checkhealth" then
        vim.wo.foldenable = false
    end
end, {
    desc = "Update format options and folding.",
})

ev.on(ev.BufReadCmd, function(args)
    vim.cmd.bdelete({ args.buf, bang = true })
    vim.cmd.edit(vim.uri.to_fname(args.file))
end, {
    desc = "Allow opening of file:/// URLs as a file.",
    nested = true,
    pattern = "file:///*",
})

ev.on(ev.BufWinEnter, function(args)
    if vim.tbl_contains(defaults.ignored.file_types, vim.bo.filetype) then
        return
    end

    local row, col = unpack(vim.api.nvim_buf_get_mark(args.buf, '"'))
    local count = vim.api.nvim_buf_line_count(args.buf)

    if row and row > 0 and row <= count then
        vim.api.nvim_win_set_cursor(0, { row, col })

        -- If we're in the middle of the file, set the cursor position and center the screen
        if count - row > ((count - 1) / 2) - 1 then
            vim.cmd.normal({ args = { "zz" }, bang = true })

        -- If we're at the end of the screen, set the cursor position and move the window up by one with C-e.
        -- This is to show that we are at the end of the file. If we did "zz" half the screen would be blank.
        elseif row == count then
            keys.feed("<C-e>", "n")
        end
    end
end, {
    desc = "Restore cursor to the last known position.",
})

ev.on({ ev.BufReadPost, ev.FileReadPost }, function()
    local line = vim.api.nvim_buf_get_lines(0, 0, 1, true)[1] or ""

    if line:sub(-1) == "\r" then
        vim.cmd(":edit ++ff=dos")
    end
end, {
    desc = "Hide Windows line endings.",
})

ev.on(ev.FileType, function()
    --
    ev.on(ev.BufWritePre, function()
        local shebang = vim.api.nvim_buf_get_lines(0, 0, 1, true)[1]

        if not shebang or not shebang:match("^#!.+") then
            return
        end

        ev.on(ev.BufWritePost, function(args)
            local filename = nvim.file.filename(args.buf)
            local fileinfo = vim.uv.fs_stat(filename)

            if not fileinfo then
                return
            end

            ---@type integer
            local mode = math.floor(fileinfo.mode)

            if bit.band(mode - 32768, 0x40) ~= 0 then
                return
            end

            vim.uv.fs_chmod(filename, bit.bor(mode, 493))
        end, { once = true })
    end)
end, {
    desc = "Mark script files with shebangs as executable on write.",
    pattern = {
        "bash",
        "fish",
        "python",
        "sh",
        "zsh",
    },
})

ev.on(ev.BufWritePre, function()
    vim.bo.undofile = false
end, {
    desc = "Disable the undo file for temporary files.",
    pattern = {
        "COMMIT_EDITMSG",
        "MERGE_MSG",
        "gitcommit",
        "*.tmp",
        "*.log",
    },
})

ev.on(ev.BufWritePre, function(args)
    pcall(vim.fs.mkdir, vim.fs.dirname(args.file), { parents = true })
end, {
    desc = "Create parent directories before write.",
})

ev.on(ev.BufWriteCmd, function()
    vim.bo.modified = false
end, {
    desc = "Don't let me write out a file named ';'",
    pattern = ";",
})

ev.on(ev.TextYankPost, function()
    -- Copy data to system clipboard only when we are pressing 'y'. 'd', 'x' will be filtered out.
    if vim.v.operator ~= "y" then
        return
    end

    local copy = function(str)
        local ok, error = pcall(vim.fn.setreg, "+", str)

        if not ok then
            Snacks.notify.error("Failed to copy to clipboard: " .. error)
            return
        end
    end

    local present, yank_data = pcall(function()
        return vim.fn.getreg('"')
    end)

    if not present then
        Snacks.notify.error('Failed to get content from register ": ' .. yank_data)
        return
    end

    if #yank_data < 1 then
        return
    end

    copy(yank_data)
end, {
    desc = "Copy yanked text to system clipboard",
    group = ev.group("SmartYank", true),
})

ev.on({ ev.TextYankPost, ev.TextPutPost }, function()
    vim.hl.hl_op({ higroup = "Visual", timeout = 300 })
end, {
    desc = "Highlight yanked and pasted text.",
})

-- Replaces Nvim's default handler, which picks the same choice but notifies "W325: Ignoring swapfile".
pcall(vim.api.nvim_del_augroup_by_name, "nvim.swapfile")

ev.on(ev.SwapExists, function()
    local swapname = vim.v.swapname
    local info = swapname and vim.fn.swapinfo(swapname) or {}
    local pid = info.pid or 0

    if pid > 0 and vim.uv.kill(pid, 0) == 0 then
        vim.v.swapchoice = "e"
    else
        vim.v.swapchoice = "d"
    end
end, {
    desc = "Automatically handle swap files to prevent E325 prompt.",
})

return {}
