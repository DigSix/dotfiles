-- ============================================
-- MY NVIM CONFIG - Inspired by @eramoss
-- For VSCode users
-- ============================================

-- ============================================
-- 1. BASIC SETTINGS
-- ============================================

-- Fix: use vim.fn.stdpath("data") instead of "~/.local/share/nvim"
-- because "~" is NOT expanded by vim.opt.rtp:prepend in Lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

vim.opt.relativenumber = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.undofile = true
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.o.background = "dark"

-- Load custom Min Dark theme from ~/.config/nvim/colors/min-dark.lua
-- No plugin needed — it is a local colorscheme file
vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function()
        vim.cmd([[colorscheme min-dark]])
    end,
})

-- ============================================
-- 2. PLUGINS (lazy.nvim)
-- ============================================
require("lazy").setup({
    { "nvim-tree/nvim-tree.lua" },
    { "nvim-tree/nvim-web-devicons" },
    { "tpope/vim-sensible" },
    { "numToStr/Comment.nvim" },
    { "lewis6991/gitsigns.nvim" },
    { "nvim-lua/plenary.nvim" },
    { "nvim-telescope/telescope.nvim" },
    -- nvim-treesitter: use config function to guarantee install settings
    -- are applied before ensure_installed runs
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            -- Force gcc compilation, no tree-sitter CLI needed
            require("nvim-treesitter.install").prefer_git = false
            require("nvim-treesitter.install").compilers = { "gcc" }
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "python", "javascript", "typescript", "tsx", "rust", "c", "cpp",
                    "lua", "go", "r", "rnoweb", "vim", "json", "yaml", "markdown", "latex",
                },
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },
    { "neovim/nvim-lspconfig" },
    { "hrsh7th/nvim-cmp" },
    { "hrsh7th/cmp-nvim-lsp" },
    { "hrsh7th/cmp-buffer" },
    { "hrsh7th/cmp-path" },
    -- R.nvim: full R workflow inside Neovim (RStudio/Positron-inspired)
    {
        "R-nvim/R.nvim",
        lazy = false,
        config = function()
            require("r").setup({
                -- Open R console in a horizontal split at the bottom (like RStudio)
                rconsole_width = 0,
                rconsole_height = 15,
                -- Highlight chunk headers in R Markdown
                hl_term = true,
                -- Auto-start R when opening .R or .Rmd files
                auto_start = "on startup",
                -- Do not show R version on startup banner
                silent_term = false,
            })
        end,
    },
})

-- ============================================
-- 3. PLUGIN SETTINGS
-- ============================================

-- NvimTree
require("nvim-tree").setup({
    sort = { sorter = "case_sensitive" },
    view = { width = 30 },
    renderer = { group_empty = true },
})

-- Comments
require("Comment").setup()

-- GitSigns
require("gitsigns").setup({
    current_line_blame = true,
    on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
        end
        map("n", "]c", gs.next_hunk)
        map("n", "[c", gs.prev_hunk)
        map("n", "<leader>gs", gs.stage_hunk)
        map("n", "<leader>gr", gs.reset_hunk)
        map("n", "<leader>gu", gs.undo_stage_hunk)
        map("n", "<leader>gp", gs.preview_hunk)
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end)
        map("n", "<leader>gd", gs.diffthis)
    end,
})

-- CMP (autocomplete)
local cmp = require("cmp")
cmp.setup({
    mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
    }),
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
    }),
})

-- Telescope
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", telescope.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fe", function()
    telescope.diagnostics({ bufnr = 0 })
end, { desc = "Errors" })

-- ============================================
-- 4. LSP CONFIG
-- ============================================
local function on_attach(client, bufnr)
    if client.server_capabilities.documentFormattingProvider then
        vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            callback = function()
                vim.lsp.buf.format({ bufnr = bufnr })
            end,
        })
    end
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr })
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = bufnr })
    vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = bufnr })
    vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { buffer = bufnr })
    vim.keymap.set({ "n", "v" }, "<leader>a", vim.lsp.buf.code_action, { buffer = bufnr })
end

-- Using vim.lsp.config() and vim.lsp.enable() — the native Neovim 0.11+ API
-- lspconfig's require() is deprecated and will be removed in v3.0.0
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local servers = {
    "pyright", "ruff", "ts_ls", "rust_analyzer",
    "clangd", "texlab", "r_language_server", "gopls"
}

for _, server in ipairs(servers) do
    vim.lsp.config(server, {
        on_attach = on_attach,
        capabilities = capabilities,
    })
end

vim.lsp.enable(servers)

-- ============================================
-- 5. TREESITTER
-- ============================================
-- Fix: treesitter config was moved into the lazy.nvim plugin spec above (section 2)
-- because require("nvim-treesitter").setup() does not exist in current nvim-treesitter versions;
-- the correct module is require("nvim-treesitter.configs").setup()

-- ============================================
-- 6. KEYMAPS (VSCode-like)
-- ============================================
vim.keymap.set("i", "<C-s>", "<Esc>:w<CR>a")
vim.keymap.set("n", "<C-s>", ":w<CR>")
vim.keymap.set("i", "<C-q>", "<Esc>:q<CR>a")
vim.keymap.set("n", "<C-q>", ":q<CR>")

vim.keymap.set("i", "<C-z>", "<Esc>uia")
vim.keymap.set("n", "<C-z>", "u")
vim.keymap.set("i", "<C-y>", "<Esc>:redo<CR>a")
vim.keymap.set("n", "<C-y>", ":redo<CR>")

vim.keymap.set("v", "<C-c>", '"+y', { silent = true })
vim.keymap.set("n", "<C-v>", '"+p', { silent = true })
vim.keymap.set("i", "<C-v>", '<Esc>"+pa', { silent = true })

vim.keymap.set("n", "<C-b>", ":NvimTreeToggle<CR>")
vim.keymap.set("n", "<leader>n", ":nohlsearch<CR>", { silent = true })

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist)

-- ============================================
-- 7. R.nvim KEYMAPS (RStudio / Positron inspired)
-- ============================================
-- Only set these keymaps when editing R or Rmd files
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "r", "rmd", "quarto" },
    callback = function()
        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = true, silent = true, desc = desc })
        end

        -- Start / focus R console (like RStudio Ctrl+1 / Ctrl+2)
        map("n", "<C-CR>",   "<Plug>RDSendLine",          "Send line to R console")
        map("i", "<C-CR>",   "<Plug>RDSendLine",          "Send line to R console")

        -- Send selection to console (like RStudio Ctrl+Enter on selection)
        map("v", "<C-CR>",   "<Plug>RDSendSelection",     "Send selection to R console")

        -- Send entire file (like RStudio Ctrl+Shift+Enter / Source)
        map("n", "<leader>rs", "<Plug>RSource",            "Source entire file")

        -- Send current chunk (Rmd/Quarto — like Ctrl+Shift+Enter in RStudio)
        map("n", "<leader>rc", "<Plug>RSendChunk",         "Send current chunk")

        -- Run all chunks above cursor (like RStudio Run All Chunks Above)
        map("n", "<leader>ra", "<Plug>RSendAboveChunks",   "Run all chunks above")

        -- Send paragraph / code block
        map("n", "<leader>rp", "<Plug>RSendParagraph",     "Send paragraph")

        -- View object under cursor as a table (like RStudio View())
        map("n", "<leader>rv", "<Plug>RViewDF",            "View dataframe")

        -- Print object to console (like typing obj in console)
        map("n", "<leader>rr", "<Plug>RDSendLine",         "Send line")

        -- Go to console / go back to editor (like Ctrl+1 / Ctrl+2 in RStudio)
        map("n", "<leader>r1", ":call g:SendCmdToR('') | wincmd j<CR>", "Focus console")
        map("n", "<leader>r2", ":wincmd k<CR>",            "Focus editor")

        -- Insert pipe operator |> (like Ctrl+Shift+M in RStudio)
        map("i", "<C-S-m>",  " |> ",                      "Insert pipe |>")
        map("n", "<C-S-m>",  "a |> <Esc>",                "Insert pipe |>")

        -- Insert assignment operator <- (like Alt+- in RStudio)
        map("i", "<M-->",    " <- ",                       "Insert assignment <-")
        map("n", "<M-->",    "a <- <Esc>",                 "Insert assignment <-")

        -- Open/close R console split
        map("n", "<leader>ro", ":RStart<CR>",              "Start R console")
        map("n", "<leader>rq", ":RStop<CR>",               "Stop R")

        -- Help for word under cursor (like F1 in RStudio)
        map("n", "<F1>",     "<Plug>RHelp",                "R help")

        -- List objects in environment (like Environment pane)
        map("n", "<leader>rl", "<Plug>RListSpace",         "List R objects")
    end,
})

-- ============================================
-- 8. AUTOCMDS
-- Force correct filetype detection for R files so treesitter
-- highlight applies correctly instead of falling back to comment color
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.R", "*.r", "*.Rmd", "*.rmd", "*.Rmarkdown", "*.qmd" },
    callback = function()
        local ext = vim.fn.expand("%:e"):lower()
        if ext == "rmd" or ext == "rmarkdown" or ext == "qmd" then
            vim.bo.filetype = "rmd"
        else
            vim.bo.filetype = "r"
        end
    end,
})
-- ============================================
vim.api.nvim_create_autocmd("BufReadPost", {
    pattern = "*",
    callback = function()
        if vim.fn.line("'\"") > 1 and vim.fn.line("'\"") <= vim.fn.line("$") then
            if not vim.fn.expand("%:p"):find(".git", 1, true) then
                vim.cmd('normal! g`"')
            end
        end
    end,
})
