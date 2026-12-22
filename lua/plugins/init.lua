return {
  {
    'windwp/nvim-autopairs',
    -- event = "InsertEnter",
    config = function()
      local Rule = require('nvim-autopairs.rule')
      local npairs = require('nvim-autopairs')
      npairs.setup {}

      local cond = require('nvim-autopairs.conds')
      npairs.add_rules({
        Rule("|", "|", "zig"):with_move(cond.done()),
        Rule("$", "$", "typst"):with_move(cond.done()),
        Rule("*", "*", "typst"):with_move(cond.done()),
      })
    end
  },
  {
    "folke/which-key.nvim",
    config = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
      require("which-key").setup {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
      }
    end
  },

  {
    "kylechui/nvim-surround",
    config = function()
      local surround = require("nvim-surround")
      surround.setup({
        surrounds = {
          ["*"] = {
            add = function()
              if vim.bo.filetype == "typst" then
                return { { "*" }, { "*" } }
              end
              return { { "/*" }, { "*/" } }
            end
          }
        }
      })
    end
  },

  {
    "mcchrish/zenbones.nvim",
    -- Optionally install Lush. Allows for more configuration or extending the colorscheme
    -- If you don't want to install lush, make sure to set g:zenbones_compat = 1
    -- In Vim, compat mode is turned on as Lush only works in Neovim.
    dependencies = "rktjmp/lush.nvim"
  },
  { "ntk148v/habamax.nvim", dependencies = { "rktjmp/lush.nvim" } },

  'sainnhe/everforest',
  "anAcc22/sakura.nvim",
  'AlexvZyl/nordic.nvim',
  "shaunsingh/nord.nvim",
  'christoomey/vim-tmux-navigator',
  'rhysd/conflict-marker.vim',
  {
    "sindrets/diffview.nvim",
    config = function()
      vim.keymap.set("n", "<leader>dfm", "<cmd>DiffviewOpen master<cr>")
      vim.keymap.set("n", "<leader>df1", "<cmd>DiffviewOpen HEAD~1<cr>")
      vim.keymap.set("n", "<leader>df2", "<cmd>DiffviewOpen HEAD~2<cr>")
      vim.keymap.set("n", "<leader>df3", "<cmd>DiffviewOpen HEAD~3<cr>")
      vim.keymap.set("n", "<C-Q>d", "<cmd>DiffviewClose<cr>")
    end,
  },
  {
    "jaimecgomezz/here.term",
    opts = {
      mappings = {
        toggle = "<D-;>",
        kill = "<D-'>",
      },
    },
  },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        -- transparent_background = true,
      })
    end
  },

  "fidian/hexmode",

  -- {
  --   'mrcjkb/haskell-tools.nvim',
  --   version = '^5', -- Recommended
  --   lazy = false,   -- This plugin is already lazy
  -- },

  {
    "typicode/bg.nvim",
    lazy = false,
    -- dependencies = "xiyaowong/transparent.nvim",
    -- config = function()
    -- end,
  },
  {
    'kungfusheep/mfd.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      require('mfd').setup({
        bright_comments = true, -- increase comment visibility (default: false)
      })

      vim.opt.guicursor = {
        "n:block-CursorNormal",
        "v:block-CursorVisual",
        "i:block-CursorInsert",
        "r-cr:block-CursorReplace",
        "c:block-CursorCommand",
      }

      require('mfd').enable_cursor_sync()
    end,
  },

  {
    "xiantang/darcula-dark.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      local hooks = require("ibl.hooks")
      hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_space_indent_level)
      hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_tab_indent_level)
      require("ibl").setup({
        scope = { enabled = false },
      })
    end,
  },

  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        -- See the configuration section for more details
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
}
