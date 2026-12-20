vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Quality of life defaults
vim.opt.clipboard = "unnamedplus" -- Sync with system clipboard
vim.opt.undofile = true           -- Persistent undo history
vim.opt.ignorecase = true         -- Case-insensitive search...
vim.opt.smartcase = true          -- ...unless uppercase is used
vim.opt.signcolumn = "yes"        -- Prevent gutter shifting
vim.opt.updatetime = 250          -- Faster hover/diagnostics
vim.opt.splitright = true         -- Vertical splits open right
vim.opt.splitbelow = true         -- Horizontal splits open below
vim.opt.scrolloff = 8             -- Keep 8 lines visible around cursor
