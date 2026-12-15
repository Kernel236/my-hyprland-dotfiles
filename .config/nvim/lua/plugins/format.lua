-- plugins/format.lua
-- Formatting on demand with conform.nvim: <leader>cf formats the buffer
-- (or the selection in visual mode). Nothing formats on save: :w / :wq
-- write the file exactly as it is.
--
-- Formatters are installed by mason (see `tools` in lsp.lua), except
-- rustfmt, which comes with the Rust toolchain (rustup).
-- :ConformInfo shows which formatter applies to the current buffer.

return {
  {
    "stevearc/conform.nvim",
    cmd  = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "v" },
        desc = "Format buffer / selection",
      },
    },
    opts = {
      formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
        sh     = { "shfmt" },
        bash   = { "shfmt" },
        c      = { "clang_format" },
        cpp    = { "clang_format" },
        rust   = { "rustfmt" },
        html   = { "prettier" },
        css    = { "prettier" },
        json   = { "prettier" },
        yaml   = { "prettier" },
        ["yaml.docker-compose"] = { "prettier" },
        markdown = { "prettier" },
      },
    },
  },
}
