local global = require("config.global")

return {
  {
    "lervag/vimtex",
    init = function()
      vim.g.vimtex_quickfix_open_on_warning = 0
      if global.is_mac then
        vim.g.vimtex_view_method = "skim"
        vim.g.vimtex_view_skim_sync = 1
        vim.g.vimtex_view_skim_activate = 1
        vim.g.vimtex_view_skim_reading_bar = 1
      end
      if global.is_linux then
        vim.g.vimtex_view_method = "zathura"
      end
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ty = {
          mason = false,
        },
        clangd = {
          mason = false,
        },
        rust_analyzer = {
          mason = false,
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.highlight.disable = { "latex" }
    end,
  },
  {
    "mrcjkb/rustaceanvim",
    opts = {
      rocks = {
        hererocks = true,
      },
    },
  },
  -- {
  --   "Olical/conjure",
  --   ft = { "racket", "scheme" }, -- etc
  --   lazy = true,
  --   init = function()
  --     -- Set configuration options here
  --     -- Uncomment this to get verbose logging to help diagnose internal Conjure issues
  --     -- This is VERY helpful when reporting an issue with the project
  --     -- vim.g["conjure#debug"] = true
  --   end,
  -- },
}
