-- plugins/git.lua
-- Git inside Neovim:
--   lazygit.nvim → the lazygit TUI in a floating window (<leader>gg)
--   gitsigns     → changed lines in the sign column, hunk navigation/actions
--
-- Keys:
--   <leader>gg   open lazygit (q closes it)
--   ]h / [h      next / previous changed hunk
--   <leader>hp   preview the hunk under the cursor
--   <leader>hr   reset (discard) the hunk under the cursor
--   <leader>hb   blame the current line

return {
  {
    "kdheepak/lazygit.nvim",
    cmd  = { "LazyGit", "LazyGitCurrentFile", "LazyGitLog" },
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs  = require("gitsigns")
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Next git hunk")
        map("[h", function() gs.nav_hunk("prev") end, "Previous git hunk")
        map("<leader>hp", gs.preview_hunk, "Preview hunk")
        map("<leader>hr", gs.reset_hunk,   "Reset hunk")
        map("<leader>hb", gs.blame_line,   "Blame line")
      end,
    },
  },
}
