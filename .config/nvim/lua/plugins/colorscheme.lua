-- plugins/colorscheme.lua
-- Catppuccin Macchiato with transparent background.
-- Opacity and blur are managed by Hyprland on the kitty window —
-- Neovim intentionally sets no background color.
--
-- Dual theme: theme-switch.sh points ~/.config/waybar/theme.css at
-- themes/<theme>.css. If that is the matrix theme, Catppuccin is recolored
-- with the matrix palette (same names as waybar/themes/matrix.css). The theme
-- is read at startup: an nvim already open keeps its colors until restarted.

local function active_theme()
  local target = vim.uv.fs_readlink(vim.fn.expand("~/.config/waybar/theme.css")) or ""
  return target:match("matrix") and "matrix" or "macchiato"
end

-- Matrix palette for catppuccin's color_overrides. overlay0-2 (comments,
-- line numbers) are brighter than in waybar so they stay readable.
local matrix = {
  rosewater = "#ffdd44", flamingo = "#ff6677", pink     = "#ff4455",
  mauve     = "#ff4455", red      = "#ff4455", maroon   = "#ff6677",
  peach     = "#ff8040", yellow   = "#ffdd44", green    = "#ff4455",
  teal      = "#cc3344", sky      = "#ff8040", sapphire = "#cc3344",
  blue      = "#e8809a", lavender = "#ff6677",
  text      = "#cc3344", subtext1 = "#aa3344", subtext0 = "#994455",
  overlay2  = "#a05a6a", overlay1 = "#8a5555", overlay0 = "#7a4848",
  surface2  = "#280808", surface1 = "#1e0606", surface0 = "#160404",
  base      = "#080000", mantle   = "#050000", crust    = "#020000",
}

return {
  "catppuccin/nvim",
  name     = "catppuccin",
  priority = 1000, -- load before all other plugins so colors are set first
  opts = {
    flavour                = "macchiato",
    transparent_background = true, -- removes Normal bg; Hyprland blur shows through
    integrations = {
      cmp             = true,
      gitsigns        = true,
      telescope       = { enabled = true },
      treesitter      = true,
      mason           = true,
      indent_blankline = { enabled = true },
      nvimtree        = true,
    },
  },
  config = function(_, opts)
    if active_theme() == "matrix" then
      opts.color_overrides = { macchiato = matrix }
    end
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin")

    -- Belt-and-suspenders: clear any bg that catppuccin might leave on floats
    vim.api.nvim_set_hl(0, "Normal",      { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC",    { bg = "none" })
  end,
}
