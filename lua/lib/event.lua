---@class lib.event
local M = {
    --- after adding a buffer to the buffer list
    BufAdd = "BufAdd",
    --- deleting a buffer from the buffer list
    BufDelete = "BufDelete",
    --- after entering a buffer
    BufEnter = "BufEnter",
    --- after renaming a buffer
    BufFilePost = "BufFilePost",
    --- before renaming a buffer
    BufFilePre = "BufFilePre",
    --- just after buffer becomes hidden
    BufHidden = "BufHidden",
    --- before leaving a buffer
    BufLeave = "BufLeave",
    --- after creating any buffer
    BufNew = "BufNew",
    --- when creating a buffer for a new file
    BufNewFile = "BufNewFile",
    --- read buffer using command
    BufReadCmd = "BufReadCmd",
    --- after reading a buffer
    BufReadPost = "BufReadPost",
    --- before reading a buffer
    BufReadPre = "BufReadPre",
    --- just before unloading a buffer
    BufUnload = "BufUnload",
    --- after showing a buffer in a window
    BufWinEnter = "BufWinEnter",
    --- just after buffer removed from window
    BufWinLeave = "BufWinLeave",
    --- just before really deleting a buffer
    BufWipeout = "BufWipeout",
    --- write buffer using command
    BufWriteCmd = "BufWriteCmd",
    --- after writing a buffer
    BufWritePost = "BufWritePost",
    --- before writing a buffer
    BufWritePre = "BufWritePre",
    --- after a channel is closed
    ChanClose = "ChanClose",
    --- info was received about channel
    ChanInfo = "ChanInfo",
    --- channel was opened
    ChanOpen = "ChanOpen",
    --- after an atomic user action
    CmdAtom = "CmdAtom",
    --- command undefined
    CmdUndefined = "CmdUndefined",
    --- command line was modified
    CmdlineChanged = "CmdlineChanged",
    --- after entering cmdline mode
    CmdlineEnter = "CmdlineEnter",
    --- before leaving cmdline mode
    CmdlineLeave = "CmdlineLeave",
    --- after entering the cmdline window
    CmdWinEnter = "CmdwinEnter",
    --- before leaving the cmdline window
    CmdWinLeave = "CmdwinLeave",
    --- after loading a colorscheme
    ColorScheme = "ColorScheme",
    --- before loading a colorscheme
    ColorSchemePre = "ColorSchemePre",
    --- after popup menu changed
    CompleteChanged = "CompleteChanged",
    --- after finishing insert complete
    CompleteDone = "CompleteDone",
    --- idem, before clearing info
    CompleteDonePre = "CompleteDonePre",
    --- cursor in same position for a while
    CursorHold = "CursorHold",
    --- idem, in Insert mode
    CursorHoldI = "CursorHoldI",
    --- cursor was moved
    CursorMoved = "CursorMoved",
    --- cursor was moved in Insert mode
    CursorMovedI = "CursorMovedI",
    --- After diagnostics have changed.
    DiagnosticChanged = "DiagnosticChanged",
    --- diffs have been updated
    DiffUpdated = "DiffUpdated",
    --- directory changed
    DirChanged = "DirChanged",
    --- after a dir listing is rendered
    DirReadPost = "DirReadPost",
    --- after changing the 'encoding' option
    EncodingChanged = "EncodingChanged",
    --- before exiting
    ExitPre = "ExitPre",
    --- append to a file using command
    FileAppendCmd = "FileAppendCmd",
    --- after appending to a file
    FileAppendPost = "FileAppendPost",
    --- before appending to a file
    FileAppendPre = "FileAppendPre",
    --- before first change to read-only file
    FileChangedRO = "FileChangedRO",
    --- after shell command that changed file
    FileChangedShell = "FileChangedShell",
    --- after (not) reloading changed file
    FileChangedShellPost = "FileChangedShellPost",
    --- read from a file using command
    FileReadCmd = "FileReadCmd",
    --- after reading a file
    FileReadPost = "FileReadPost",
    --- before reading a file
    FileReadPre = "FileReadPre",
    --- new file type detected (user defined)
    FileType = "FileType",
    --- write to a file using command
    FileWriteCmd = "FileWriteCmd",
    --- after writing a file
    FileWritePost = "FileWritePost",
    --- before writing a file
    FileWritePre = "FileWritePre",
    --- after reading from a filter
    FilterReadPost = "FilterReadPost",
    --- before reading from a filter
    FilterReadPre = "FilterReadPre",
    --- after writing to a filter
    FilterWritePost = "FilterWritePost",
    --- before writing to a filter
    FilterWritePre = "FilterWritePre",
    --- got the focus
    FocusGained = "FocusGained",
    --- lost the focus to another app
    FocusLost = "FocusLost",
    --- if calling a function which doesn't exist
    FuncUndefined = "FuncUndefined",
    --- after starting the GUI
    GUIEnter = "GUIEnter",
    --- after starting the GUI failed
    GUIFailed = "GUIFailed",
    --- when changing Insert/Replace mode
    InsertChange = "InsertChange",
    --- before inserting a char
    InsertCharPre = "InsertCharPre",
    --- when entering Insert mode
    InsertEnter = "InsertEnter",
    --- just after leaving Insert mode
    InsertLeave = "InsertLeave",
    --- just before leaving Insert mode
    InsertLeavePre = "InsertLeavePre",
    -- after an LSP client attaches to a buffer
    LspAttach = "LspAttach",
    -- after an LSP client detaches from a buffer
    LspDetach = "LspDetach",
    -- after an LSP request is started, canceled, or completed
    LspRequest = "LspRequest",
    -- after an LSP notice has been sent to the server
    LspNotify = "LspNotify",
    -- after a visible LSP token is updated
    LspTokenUpdate = "LspTokenUpdate",
    -- after a LSP progress update
    LspProgress = "LspProgress",
    --- just before popup menu is displayed
    MenuPopup = "MenuPopup",
    --- after changing the mode
    ModeChanged = "ModeChanged",
    --- after setting any option
    OptionSet = "OptionSet",
    --- after :make, :grep etc.
    QuickFixCmdPost = "QuickFixCmdPost",
    --- before :make, :grep etc.
    QuickFixCmdPre = "QuickFixCmdPre",
    --- before :quit
    QuitPre = "QuitPre",
    --- upon string reception from a remote vim
    RemoteReply = "RemoteReply",
    --- when the search wraps around the document
    SearchWrapped = "SearchWrapped",
    --- after loading a session file
    SessionLoadPost = "SessionLoadPost",
    --- before :mksession writes a session file
    SessionWritePre = "SessionWritePre",
    --- after ":!cmd"
    ShellCmdPost = "ShellCmdPost",
    --- after ":1,2!cmd", ":w !cmd", ":r !cmd".
    ShellFilterPost = "ShellFilterPost",
    --- after nvim process received a signal
    Signal = "Signal",
    --- sourcing a Vim script using command
    SourceCmd = "SourceCmd",
    --- after sourcing a Vim script
    SourcePost = "SourcePost",
    --- before sourcing a Vim script
    SourcePre = "SourcePre",
    --- spell file missing
    SpellFileMissing = "SpellFileMissing",
    --- after reading from stdin
    StdinReadPost = "StdinReadPost",
    --- before reading from stdin
    StdinReadPre = "StdinReadPre",
    --- found existing swap file
    SwapExists = "SwapExists",
    --- syntax selected
    Syntax = "Syntax",
    --- a tab has closed
    TabClosed = "TabClosed",
    --- after entering a tab page
    TabEnter = "TabEnter",
    --- before leaving a tab page
    TabLeave = "TabLeave",
    --- after tabs are reordered
    TabMoved = "TabMoved",
    --- when creating a new tab
    TabNew = "TabNew",
    --- after entering a new tab
    TabNewEntered = "TabNewEntered",
    --- after changing 'term'
    TermChanged = "TermChanged",
    --- after the process exits
    TermClose = "TermClose",
    --- after entering Terminal mode
    TermEnter = "TermEnter",
    --- after leaving Terminal mode
    TermLeave = "TermLeave",
    --- after opening a terminal buffer
    TermOpen = "TermOpen",
    --- after setting "v:termresponse"
    TermResponse = "TermResponse",
    --- text was modified
    TextChanged = "TextChanged",
    --- text was modified in Insert mode(no popup)
    TextChangedI = "TextChangedI",
    --- text was modified in Insert mode(popup)
    TextChangedP = "TextChangedP",
    --- after putting text
    TextPutPost = "TextPutPost",
    --- before putting text
    TextPutPre = "TextPutPre",
    --- after a yank or delete was done (y, d, c)
    TextYankPost = "TextYankPost",
    --- after UI attaches
    UIEnter = "UIEnter",
    --- after UI detaches
    UILeave = "UILeave",
    --- user defined autocommand
    User = "User",
    --- after starting Vim
    VimEnter = "VimEnter",
    --- before exiting Vim
    VimLeave = "VimLeave",
    --- before exiting Vim and writing ShaDa file
    VimLeavePre = "VimLeavePre",
    --- after Vim window was resized
    VimResized = "VimResized",
    --- after Nvim is resumed
    VimResume = "VimResume",
    --- before Nvim is suspended
    VimSuspend = "VimSuspend",
    --- after closing a window
    WinClosed = "WinClosed",
    --- after entering a window
    WinEnter = "WinEnter",
    --- before leaving a window
    WinLeave = "WinLeave",
    --- when entering a new window
    WinNew = "WinNew",
    --- after scrolling a window
    WinScrolled = "WinScrolled",

    --- Startup event after a file is loaded.
    --- Expands to { BufReadPost, BufNewFile, BufWritePre } for zpack event triggers.
    LazyFile = { "BufReadPost", "BufNewFile", "BufWritePre" },

    --- Triggered after UIEnter + vim.schedule (supported natively by zpack)
    VeryLazy = "VeryLazy",

    --- For dynamic registration: User pattern
    LspDynamicCapability = "LspDynamicCapability",

    --- Switch on LSP method support: User pattern.
    LspSupportsMethod = "LspSupportsMethod",

    --- Built in Package Management
    PackChangedPre = "PackChangedPre",
    PackChanged = "PackChanged",
    Progress = "Progress",
}

---@alias Event string | string[] | vim.api.keyset.events | vim.api.keyset.events[]

---@alias EventOpts vim.api.keyset.create_autocmd | table<string, any>
---@alias EventCallback string|(fun(args: vim.api.keyset.create_autocmd.callback_args): boolean?)

---@param event Event
---@param callback EventCallback|EventOpts
---@param opts EventOpts?
---@return integer
function M.on(event, callback, opts)
    local autocmd_opts = vim.deepcopy(opts or {}, true)
    local autocmd_callback = callback --[[@as EventCallback?]]

    local events = event --[[@as vim.api.keyset.events|vim.api.keyset.events[] ]]
    if type(event) == "string" then
        events = { event } --[[@as vim.api.keyset.events[] ]]
    end

    if type(callback) == "table" then
        autocmd_opts = vim.deepcopy(callback --[[@as EventOpts]], true) --[[@as EventOpts]]
        autocmd_callback = autocmd_opts.callback --[[@as EventCallback?]]
        autocmd_opts.callback = nil
    end

    if autocmd_callback ~= nil then
        autocmd_opts.callback = autocmd_callback
    end

    return vim.api.nvim_create_autocmd(events, autocmd_opts --[[@as vim.api.keyset.create_autocmd]])
end

---@param event string
---@param opts? table<string, any>
---@return nil
function M.emit(event, opts)
    if M[event] then
        local autocmd_opts = (opts or {}) --[[@as vim.api.keyset.exec_autocmds]]
        vim.api.nvim_exec_autocmds(event --[[@as vim.api.keyset.events]], autocmd_opts)
    else
        Snacks.notify.error("Unknown event: " .. event)
    end
end

--- Create an autocommand group.
--- @param name string The name of the group.
--- @param clear boolean? Whether to clear the group. Defaults to true.
--- @return integer
function M.group(name, clear)
    if clear == nil then
        clear = true
    end

    return vim.api.nvim_create_augroup(vim.env.USER .. "/" .. name, { clear = clear })
end

---@param name string
---@return boolean?
M.is_loaded = function(name)
    local state = require("zpack.state")
    local entry = state.spec_registry[state.name_to_src[name] or ""]
    return not entry or entry.load_status == "loaded"
end

---@param name string
---@param fn fun(name:string?)
function M.on_load(name, fn)
    if M.is_loaded(name) then
        fn(name)
    else
        -- Poll until the plugin is loaded. zpack doesn't emit per-plugin load events.
        local timer = vim.uv.new_timer()

        if timer then
            timer:start(
                50,
                50,
                vim.schedule_wrap(function()
                    if M.is_loaded(name) then
                        timer:stop()
                        timer:close()
                        fn(name)
                    end
                end)
            )

            -- Give up after 30 seconds
            vim.defer_fn(function()
                if not timer:is_closing() then
                    timer:stop()
                    timer:close()
                end
            end, 30000)
        end
    end
end

return M
