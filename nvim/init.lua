---------------------------------------------------------
-- LEADER + BASIC SETTINGS
---------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

vim.o.number = true
vim.o.mouse = "a"
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = "unnamedplus" end)
vim.o.undofile = true
vim.o.signcolumn = "yes"
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.timeoutlen = 300
vim.o.updatetime = 250
vim.o.cursorline = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

---------------------------------------------------------
-- LAZY INSTALL
---------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

---------------------------------------------------------
-- PLUGINS
---------------------------------------------------------
require("lazy").setup({

  -------------------------------------------------------
  -- COLORS
  -------------------------------------------------------
  {
     "catppuccin/nvim",
      name = "catppuccin",
      priority = 1000,
      config = function()
        require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        integrations = {
          treesitter = true,
          neotree = true,
          gitsigns = true,
          telescope = true,
          cmp = true,
          native_lsp = {
            enabled = true,
            virtual_text = {
              errors = { "italic" },
              hints = { "italic" },
              warnings = { "italic" },
              information = { "italic" },
            },
            underlines = {
              errors = { "underline" },
              hints = { "underline" },
              warnings = { "underline" },
              information = { "underline" },
            },
           },
         },
       })

      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },
  -------------------------------------------------------
  -- FILE EXPLORER
  -------------------------------------------------------
  {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("neo-tree").setup({
      -- три источника: файлы, git, буферы
      sources = { "filesystem", "git_status", "buffers" },

      -- ВКЛАДКИ СВЕРХУ (как IDE)
      source_selector = {
        winbar = true,          -- показывать вкладки в верхней панели окна
        statusline = false,
        content_layout = "center",
        tabs_layout = "equal",
        sources = {
          { source = "filesystem", display_name = "  Files " },
          { source = "git_status", display_name = "  Git " },
          { source = "buffers",    display_name = " 󰈙 Buffers " },
        },
      },

      filesystem = {
        follow_current_file = true,
        hijack_netrw_behavior = "open_default",
      },

      window = {
        width = 34,
        mappings = {
          ["<space>"] = "toggle_node",
          ["l"] = "open",
          ["h"] = "close_node",
        },
      },
    })

    -- Клавиши для быстрого открытия нужной вкладки
    vim.keymap.set("n", "<leader>e", "<cmd>Neotree left filesystem<CR>", { desc = "Explorer (files)" })
    vim.keymap.set("n", "<leader>g", "<cmd>Neotree left git_status<CR>", { desc = "Explorer (git)" })
    vim.keymap.set("n", "<leader>b", "<cmd>Neotree left buffers<CR>",    { desc = "Explorer (buffers)" })
  end,
},

  -------------------------------------------------------
  -- TREESITTER
  -------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      auto_install = true,
      ensure_installed = {
        "lua", "vim",
        "javascript", "typescript", "tsx",
        "json", "html", "css", "scss",
        "scala",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts) require("nvim-treesitter.configs").setup(opts) end,
  },

  -------------------------------------------------------
  -- GIT SIGNS
  -------------------------------------------------------
  {
    "lewis6991/gitsigns.nvim",
    config = function() require("gitsigns").setup() end,
  },

  -------------------------------------------------------
  -- STATUSLINE
  -------------------------------------------------------
  {
    "echasnovski/mini.statusline",
    config = function() require("mini.statusline").setup({ use_icons = true }) end,
  },

  -------------------------------------------------------
  -- COMPLETION (BLINK)
  -------------------------------------------------------
  {
    "saghen/blink.cmp",
    event = "InsertEnter",
    version = "1.*",
    opts = {
      appearance = { nerd_font_variant = "mono" },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      keymap = { preset = "default" },
    },
  },
 
{
  "neovim/nvim-lspconfig",
  config = function()
    local lsp = vim.lsp
    local caps = require("blink.cmp").get_lsp_capabilities()

    -- Helper: auto start server when opening matching filetypes
    local function start_server(opts)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = opts.ft,
        callback = function()
          local root = vim.fs.root(0, opts.root)
          if root then
            lsp.start(vim.tbl_deep_extend("force", opts.config, {
              root_dir = root,
              capabilities = caps,
            }))
          end
        end,
      })
    end

    -------------------------
    -- TypeScript / React
    -------------------------
    start_server({
      ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
      root = { "tsconfig.json", "package.json" },
      config = {
        name = "tsserver",
        cmd = { "typescript-language-server", "--stdio" },
      },
    })

    -------------------------
    -- ESLint
    -------------------------
    start_server({
      ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
      root = { ".eslintrc", ".eslintrc.js", ".eslintrc.json" },
      config = {
        name = "eslint",
        cmd = { "vscode-eslint-language-server", "--stdio" },
        settings = { workingDirectory = { mode = "auto" } },
      },
    })

    -------------------------
    -- CSS / SCSS
    -------------------------
    start_server({
      ft = { "css", "scss" },
      root = { "package.json" },
      config = {
        name = "cssls",
        cmd = { "css-languageserver", "--stdio" },
      },
    })

    -------------------------
    -- JSON
    -------------------------
    start_server({
      ft = { "json", "jsonc" },
      root = { "package.json" },
      config = {
        name = "jsonls",
        cmd = { "vscode-json-language-server", "--stdio" },
      },
    })

    -------------------------
    -- Deno
    -------------------------
    start_server({
      ft = { "typescript", "javascript" },
      root = { "deno.json", "deno.jsonc" },
      config = {
        name = "denols",
        cmd = { "deno", "lsp" },
      },
    })
  end,
},


  -------------------------------------------------------
  -- SCALA METALS (not through mason)
  -------------------------------------------------------
  {
    "scalameta/nvim-metals",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "scala", "sbt" },
    config = function()
      local metals = require("metals")
      local cfg = metals.bare_config()
      cfg.capabilities = require("blink.cmp").get_lsp_capabilities()

      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "scala", "sbt" },
        callback = function() metals.initialize_or_attach(cfg) end,
      })
    end,
  },

  -------------------------------------------------------
  -- FORMATTER
  -------------------------------------------------------
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = { timeout_ms = 300 },
      formatters_by_ft = {
        javascript = { "prettierd" },
        typescript = { "prettierd" },
        javascriptreact = { "prettierd" },
        typescriptreact = { "prettierd" },
        json = { "prettierd" },
        css = { "prettierd" },
        scss = { "prettierd" },
        html = { "prettierd" },
      },
    },
    config = function(_, opts) require("conform").setup(opts) end,
  },

})

