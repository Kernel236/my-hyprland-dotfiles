-- plugins/lsp.lua
-- LSP stack, using the Neovim 0.11+ API (vim.lsp.config / vim.lsp.enable):
--   mason                → installs server and formatter binaries (:Mason)
--   mason-tool-installer → declares what mason must install on startup
--   nvim-lspconfig       → ships default configs for each server (cmd,
--                          filetypes, root markers) under lsp/<name>.lua
--   vim.lsp.enable       → starts the servers listed below
--
-- The old require("lspconfig").<server>.setup{} framework is deprecated and
-- printed a warning on every start.
--
-- To add a language: add its mason package to `tools`, its lspconfig name to
-- `servers` (`:help lspconfig-all` lists them), and its parser in treesitter.lua.

-- lspconfig names of the servers to start
local servers = {
  "pyright",                          -- Python
  "bashls",                           -- Bash / sh
  "clangd",                           -- C / C++
  "rust_analyzer",                    -- Rust
  "html",                             -- HTML
  "cssls",                            -- CSS / SCSS / Less
  "lua_ls",                           -- Lua (this Neovim config)
  "dockerls",                         -- Dockerfile
  "docker_compose_language_service",  -- docker-compose.yml / compose.yaml
  "yamlls",                           -- YAML
}

-- mason package names (servers + formatters used by plugins/format.lua)
local tools = {
  "pyright", "bash-language-server", "clangd", "rust-analyzer",
  "html-lsp", "css-lsp", "lua-language-server",
  "dockerfile-language-server", "docker-compose-language-service", "yaml-language-server",
  -- formatters
  "ruff", "shfmt", "clang-format", "prettier",
}

return {
  -- ── Mason: package manager for servers and formatters ──────────────────────
  {
    "williamboman/mason.nvim",
    opts = {
      ui = { border = "rounded" },
    },
  },

  -- ── mason-tool-installer: declarative install of `tools` ───────────────────
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = tools,
      auto_update  = false, -- don't silently update tools on every start
      run_on_start = true,  -- install missing tools on launch
    },
  },

  -- ── mason-lspconfig: kept only for mason ↔ lspconfig name mapping ──────────
  -- automatic_enable = false: servers are enabled explicitly below, so this
  -- file is the single place that decides what runs.
  {
    "williamboman/mason-lspconfig.nvim",
    opts = { automatic_enable = false },
  },

  -- ── nvim-lspconfig: default server configs + enabling ──────────────────────
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp", -- completion capabilities for nvim-cmp
    },
    config = function()
      -- Applies to every server: tell servers that nvim-cmp can display
      -- snippets, documentation, etc. in the completion menu
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Lua: know about the `vim` global when editing the Neovim config
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },     -- no "undefined global vim"
            workspace   = { checkThirdParty = false },  -- don't prompt about luassert etc.
            telemetry   = { enable = false },
          },
        },
      })

      -- Compose files are plain "yaml" by default; the compose server only
      -- attaches to "yaml.docker-compose" (yamlls keeps working on it too)
      vim.filetype.add({
        filename = {
          ["compose.yaml"]        = "yaml.docker-compose",
          ["compose.yml"]         = "yaml.docker-compose",
          ["docker-compose.yaml"] = "yaml.docker-compose",
          ["docker-compose.yml"]  = "yaml.docker-compose",
        },
      })

      vim.lsp.enable(servers)
    end,
  },
}
