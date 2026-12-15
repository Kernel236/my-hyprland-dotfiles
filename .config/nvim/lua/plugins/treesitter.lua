-- plugins/treesitter.lua
-- Syntax highlighting and indentation via tree-sitter grammars.
--
-- nvim-treesitter `main` branch: the plugin only installs parsers and queries.
-- Highlighting is built into Neovim (vim.treesitter.start), so it is enabled
-- per buffer from a FileType autocmd below. The old `master` options
-- (ensure_installed, highlight = { enable = true }, ...) no longer exist.
--
-- Requires the `tree-sitter` CLI (package tree-sitter-cli) to build parsers.
-- Parsers live in ~/.local/share/nvim/site/parser. Commands: :TSInstall <lang>,
-- :TSUpdate, :TSUninstall <lang>. Check status with :checkhealth nvim-treesitter

local parsers = {
  -- Languages you code in
  "python", "bash", "c", "rust", "html", "css",
  -- Embedded in HTML / support for config files, docs, containers
  "javascript", "json", "yaml", "toml", "dockerfile",
  "markdown", "markdown_inline",
  -- Neovim itself (editing this config, :help pages)
  "lua", "vim", "vimdoc", "query",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy  = false,        -- the main branch does not support lazy-loading
    build = ":TSUpdate",  -- parsers must match the plugin version after updates
    config = function()
      -- Installs only what is missing; runs asynchronously, no-op when up to date
      require("nvim-treesitter").install(parsers)

      -- Compose files get the "yaml.docker-compose" filetype (see lsp.lua):
      -- highlight them with the yaml parser
      vim.treesitter.language.register("yaml", "yaml.docker-compose")

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
        callback = function(ev)
          -- pcall: filetypes without a parser keep Vim's regex highlighting
          if pcall(vim.treesitter.start, ev.buf) then
            -- tree-sitter based indentation (replaces smartindent for these buffers)
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
