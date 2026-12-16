-- plugins/whichkey.lua
-- Press <leader> (Space) or another prefix (g, [, ], <C-w>...) and wait:
-- a popup lists every key that can follow, with its description.
-- Descriptions come from the `desc` field of each mapping.

return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 400, -- ms before the popup appears
      spec = {
        -- group names shown in the <leader> popup
        { "<leader>f", group = "find (telescope)" },
        { "<leader>g", group = "git" },
        { "<leader>h", group = "git hunk" },
        { "<leader>c", group = "code" },
        { "<leader>r", group = "rename" },
      },
    },
  },
}
