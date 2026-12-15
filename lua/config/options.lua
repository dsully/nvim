vim.o.autoread = true -- update file content if it has been modified on disk
vim.o.backup = false
vim.o.completeopt = "menu,menuone,noselect"
vim.o.confirm = true
vim.o.expandtab = true
vim.o.exrc = true
vim.o.fileformats = "unix" -- force \n
vim.o.foldenable = false
vim.o.grepprg = "rg --engine auto --vimgrep --smart-case --hidden"
vim.o.grepformat = "%f:%l:%c:%m"
vim.o.guicursor = "a:blinkon10" -- Blink the cursor.
vim.o.guifont = "Hack Nerd Font"
vim.o.ignorecase = true
vim.o.jumpoptions = "stack"
vim.o.laststatus = 3 -- Global status line.
vim.o.mouse = ""
vim.o.mousemodel = "extend"
vim.o.mousescroll = "ver:0,hor:0" -- Disable mouse scrolling.
vim.o.number = false
vim.o.pumblend = 10 -- Popup blend
vim.o.pumheight = 10 -- maximum number of completion-menu items
vim.o.sessionoptions = "buffers,curdir,globals,options,skiprtp"
vim.o.shell = "sh" -- plugins expect bash - not fish, zsh, etc
vim.o.shiftwidth = 4
vim.o.signcolumn = "yes" -- Always show the gutter.
vim.o.showbreak = ">"
vim.o.showmatch = true -- Match brackets
vim.o.showtabline = 2 -- https://github.com/zeioth/heirline-components.nvim/issues/11
vim.o.smartcase = false
vim.o.smartindent = true
vim.o.smoothscroll = true
vim.o.spell = false
vim.o.spellcapcheck = "" -- don't check for capital letters at start of sentence.
vim.o.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
vim.opt.spelloptions:append("camel,noplainbuffer")
vim.o.spellsuggest = "best,9"
vim.o.splitkeep = "screen"
vim.opt.shortmess:append("WIcqu")
vim.o.softtabstop = 4
vim.o.termguicolors = true
vim.o.textwidth = 160
vim.o.ttimeout = true
vim.o.updatetime = 250 -- milliseconds to write the swap file.
vim.opt.wildignore:append(".DS_Store")
vim.o.winborder = "single"

-- Don't create root-owned files.
if vim.env.USER == "root" then
    vim.o.undofile = false
    vim.o.shada = ""
else
    -- Modified from https://github.com/disrupted/dotfiles
    --
    -- Disable global shada; create separate shadafile for each workspace
    -- Ensures project-scoped jumplist, marks, etc.
    --
    ---@return string
    local shadafile = function()
        local file = require("lib.file")
        local cwd = file.cwd()

        local config = tostring(vim.fn.stdpath("config"))
        local rel_to_config = vim.fs.relpath(config, cwd)
        local git_root = rel_to_config and config or file.git_root(true)

        if not git_root then
            return "NONE"
        end

        local git_uid = vim.fs.basename(git_root) .. "-" .. vim.fn.sha256(git_root):sub(1, 8)

        return vim.fn.stdpath("state") .. "/shada/" .. git_uid .. ".shada"
    end

    vim.o.shadafile = shadafile()

    vim.o.undofile = true
end

-- Mappings --
vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- Disable unused providers.
vim.g.loaded_node_provider = 0
vim.g.loaded_python_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.g.colorscheme = "nordish"
vim.cmd.colorscheme(vim.g.colorscheme)

vim.g.clipboard = {
    name = "OSC 52",
    copy = {
        ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
        ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
        ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
        ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
    },
}
