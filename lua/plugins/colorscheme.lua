-- Pywal colorscheme + transparency for LazyVim
-- This file enables the pywal theme and applies transparent backgrounds

return {
  -- 1) Set LazyVim to use the pywal colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "pywal",
    },
  },

  -- 2) Pywal plugin
  {
    "AlphaTechnolog/pywal.nvim",
    name = "pywal",
    lazy = false, -- load at startup
    priority = 1000, -- load before other UI plugins
    init = function()
      -- Ensure transparency is re-applied whenever a colorscheme is set
      local aug = vim.api.nvim_create_augroup("UserTransparentBG", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = aug,
        callback = function()
          -- Minimal set of highlight groups for transparent backgrounds
          local groups = {
            "Normal",
            "NormalNC",
            "NormalFloat",
            "FloatBorder",
            "SignColumn",
            "FoldColumn",
            "LineNr",
            "CursorLineNr",
            "StatusLine",
            "Pmenu",
            "PmenuSel",
            -- common plugin UIs
            "TelescopeNormal",
            "TelescopeBorder",
            "NeoTreeNormal",
            "NeoTreeNormalNC",
          }
          for _, g in ipairs(groups) do
            pcall(vim.api.nvim_set_hl, 0, g, { bg = "none" })
          end
        end,
      })
    end,
    config = function()
      -- Initialize pywal. Requires that you have run `wal` to generate cache colors.
      require("pywal").setup()
      -- If LazyVim hasn't set the colorscheme yet, set it explicitly
      if vim.g.colors_name ~= "pywal" then
        pcall(vim.cmd.colorscheme, "pywal")
      end
    end,
  },
}
