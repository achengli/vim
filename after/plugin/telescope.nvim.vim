nnoremap ff <cmd>Telescope file_browser path=%:p:h select_buffer=true<cr>
nnoremap \\ <cmd>Telescope buffers<cr>

lua << EOF
local actions = require'telescope.actions'
require'telescope'.setup{
defaults = {
    prompt_prefix = '$ ',
    initial_mode = 'normal',
    winblend = 20,
    mappings = {
        n = {
            ['q'] = actions.close
        }
        }
    },
extensions = {
    file_browser = {
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
            width = 0.9,
            height = 0.8,
            preview_width = 0.5,
        },
        hidden = true,
        no_ignore = true,

    }
    }
}

require'telescope'.load_extension('file_browser')
local builtin = require'telescope.builtin'
vim.keymap.set('n', 'sf', function() builtin.resume() end)

EOF
