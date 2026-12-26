return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    'nvim-telescope/telescope-ui-select.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  config = function()
    local telescope = require('telescope')
    local actions = require('telescope.actions')

    telescope.setup({
      defaults = {
        mappings = {
          i = {
            ['<C-k>'] = actions.move_selection_previous,
            ['<C-j>'] = actions.move_selection_next,
            ['<C-q>'] = actions.send_selected_to_qflist + actions.open_qflist,
            ['<Esc>'] = actions.close,
          },
        },
        layout_strategy = 'horizontal',
        layout_config = {
          horizontal = { preview_width = 0.55 },
          width = 0.87,
          height = 0.80,
        },
        file_ignore_patterns = {
          'node_modules', '.git/', 'dist/', 'build/', '%.lock'
        },
        path_display = { 'truncate' },
      },

      pickers = {
        find_files = {
          hidden = true,
        },
        live_grep = {
          additional_args = { '--hidden' },
        },
      },

      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = 'smart_case',
        },
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },
      },
    })

    telescope.load_extension('fzf')
    telescope.load_extension('ui-select')

    -- Keymaps
    local keymap = vim.keymap.set
    local builtin = require('telescope.builtin')

    keymap('n', '<leader>ff', builtin.find_files,           { desc = 'Find files' })
    keymap('n', '<leader>fg', builtin.live_grep,            { desc = 'Live grep' })
    keymap('n', '<leader>fb', builtin.buffers,              { desc = 'Buffers' })
    keymap('n', '<leader>fh', builtin.help_tags,            { desc = 'Help tags' })
    keymap('n', '<leader>fr', builtin.oldfiles,             { desc = 'Recent files' })
    keymap('n', '<leader>fc', builtin.grep_string,          { desc = 'Find word under cursor' })
    keymap('n', '<leader>fd', builtin.diagnostics,          { desc = 'Diagnostics' })
    keymap('n', '<leader>fs', builtin.lsp_document_symbols, { desc = 'Document symbols' })
    keymap('n', '<leader>fw', builtin.lsp_workspace_symbols,{ desc = 'Workspace symbols' })
    keymap('n', '<leader>gc', builtin.git_commits,          { desc = 'Git commits' })
    keymap('n', '<leader>gb', builtin.git_branches,         { desc = 'Git branches' })
  end,
}
