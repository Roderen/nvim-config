return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    lazy = true, -- neo-tree will lazily load itself
    opts = {
      default_component_configs = {
        name = {
          use_git_status_colors = true,
        },

        git_status = {
          symbols = {
            added     = "A",
            modified  = "M",
            deleted   = "D",
            renamed   = "R",
            untracked = "U",
            ignored   = "I",
            unstaged  = "  ",
            staged    = "",
            conflict  = "",
          },
        },
      },

      source_selector = {
        winbar = true,
        statusline = false
      },

      window = {
        position = "right",
        width = 50,
      },

      filesystem = {
        window = {
          mapping = {
            ["ga"] = "git_add_file",
            ["gu"] = "git_unstage_file",
            ["gr"] = "git_revert_file",
            ["gA"] = "git_add_all",
            ["gc"] = "git_commit",
            ["gp"] = "git_push",
          },
        },

        filtered_items = {
          visible = false,
          hide_gitignored = true,
          hide_dotfiles = false,
          never_show = {
            ".git"
          },
          always_show = {
            "logs",
            "dist",
            "build",
            ".env",
            ".env.example",
          }
        },
      },
    },
  }
}
