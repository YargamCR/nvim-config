-- ==========================================
-- BASIC SETTINGS
-- ==========================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
vim.opt.scrolloff = 8

-- ==========================================
-- LAZY.NVIM INSTALLATION
-- ==========================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

-- ==========================================
-- PLUGINS
-- ==========================================

require("lazy").setup({

    -- COLORS
    {
        "folke/tokyonight.nvim",
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("tokyonight-night")
        end,
    },

    -- ICONS
    {
        "nvim-tree/nvim-web-devicons",
    },

    -- FILE EXPLORER
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
        },
    },

    -- FUZZY FINDER
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
    },

    -- TREESITTER
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "lua",
                    "python",
                    "cpp",
                    "c",
                    "c_sharp",
                    "cmake",
                    "bash",
                    "json",
                    "markdown",
                },
            })
        end,
    },

    -- LSP
    {
        "neovim/nvim-lspconfig",
    },

    -- MASON
    {
        "mason-org/mason.nvim",
        config = true,
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
    },

    -- AUTOCOMPLETE
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
    },

    -- FORMATTING
    {
        "stevearc/conform.nvim",
    },

    -- GIT
    {
        "lewis6991/gitsigns.nvim",
        config = true,
    },

    -- STATUS LINE
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        config = true,
    },

})

-- ==========================================
-- LSP CONFIGURATION
-- ==========================================

local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("pyright", {
    capabilities = capabilities,
})

vim.lsp.config("clangd", {
    capabilities = capabilities,
})

vim.lsp.config("omnisharp", {
    capabilities = capabilities,
})

vim.lsp.enable({
    "pyright",
    "clangd",
    "omnisharp",
})

-- ==========================================
-- AUTOCOMPLETE CONFIGURATION
-- ==========================================

local cmp = require("cmp")

cmp.setup({

    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },

    mapping = cmp.mapping.preset.insert({

        ["<C-Space>"] = cmp.mapping.complete(),

        ["<CR>"] = cmp.mapping.confirm({
            select = true,
        }),

        ["<Tab>"] = cmp.mapping.select_next_item(),

        ["<S-Tab>"] = cmp.mapping.select_prev_item(),

    }),

    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "buffer" },
        { name = "path" },
    },

})

-- ==========================================
-- FORMATTING
-- ==========================================

require("conform").setup({

    formatters_by_ft = {

        python = { "ruff_format" },

        cpp = { "clang_format" },
        c = { "clang_format" },

        cs = { "csharpier" },

    },

    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },

})

-- ==========================================
-- KEYBINDINGS
-- ==========================================

local map = vim.keymap.set

-- FILE EXPLORER
map("n", "<leader>e", "<cmd>Neotree toggle<CR>")

-- TELESCOPE
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")

-- LSP
map("n", "gd", vim.lsp.buf.definition)
map("n", "gr", vim.lsp.buf.references)
map("n", "K", vim.lsp.buf.hover)

map("n", "<leader>rn", vim.lsp.buf.rename)
map("n", "<leader>ca", vim.lsp.buf.code_action)

-- FORMATTING
map("n", "<leader>f", function()
    require("conform").format({
        async = true,
        lsp_format = "fallback",
    })
end)

-- SAVE
map("n", "<C-s>", "<cmd>w<CR>")

-- CLEAR SEARCH HIGHLIGHTS
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- BETTER WINDOW NAVIGATION
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Buffer navigation
vim.keymap.set("n", "<Tab>", "<cmd>bnext<CR>")
vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<CR>")

-- Close current buffer
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<CR>")

-- Window resizing
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>")
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>")
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>")

