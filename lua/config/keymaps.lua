vim.g.mapleader = ' '

local map = vim.keymap.set

-- General
map('n', '<leader>w', ':w<CR>', { desc = 'Save' })
map('n', '<leader>q', ':q<CR>', { desc = 'Quit' })

-- Split navigation
map('n', '<M-h>', '<C-w>h', { desc = 'Move to left split' })
map('n', '<M-j>', '<C-w>j', { desc = 'Move to lower split' })
map('n', '<M-k>', '<C-w>k', { desc = 'Move to upper split' })
map('n', '<M-l>', '<C-w>l', { desc = 'Move to right split' })

-- Stupid shift enter behavior fix
map('n', '<S-CR>', '<CR>', { desc = 'Fix ass shift+enter behavior' })

-- Conform (formatters)
vim.keymap.set(
    { 'n', 'v' },
    '<leader>cf',
    function()
        require('conform').format {
            lsp_format = 'fallback',
            async = true,
        }
    end,
    { desc = 'Format buffer or selection' }
)

-- Explorer
map('n', '<leader>e', function() Snacks.explorer() end, { desc = 'Snacks Explorer' })

-- Snacks
map('n', '<leader>ff', function() Snacks.picker.files() end, { desc = 'Find files' })
map('n', '<leader>fg', function() Snacks.picker.grep() end, { desc = 'Live grep' })
map('n', '<leader>fb', function() Snacks.picker.buffers() end, { desc = 'Buffers' })
map('n', '<leader>fh', function() Snacks.picker.help() end, { desc = 'Help tags' })
map('n', '<leader>fm', function() Snacks.picker.man() end, { desc = 'Man pages' })
map('n', '<leader>fr', function() Snacks.picker.resume() end, { desc = 'Resume picker' })

map({ 'n', 't' }, '<C-;>', function() Snacks.terminal() end, { desc = 'Toggle Terminal' })

-- Undotree
map('n', '<leader>u', vim.cmd.UndotreeToggle, { desc = 'Toggle Undotree' })

-- Lazygit
map('n', '<leader>lg', ':LazyGit<CR>', { desc = 'Open Lazygit' })

-- code_runner.nvim
map('n', '<leader>rr', ':RunCode<CR>', { desc = 'Run code' })
map('n', '<leader>rf', ':RunFile<CR>', { desc = 'Run file' })
map('n', '<leader>rft', ':RunFile tab<CR>', { desc = 'Run file in tab' })
map('n', '<leader>rp', ':RunProject<CR>', { desc = 'Run project' })
map('n', '<leader>rc', ':RunClose<CR>', { desc = 'Close runner' })
map('n', '<leader>crf', ':CRFiletype<CR>', { desc = 'Edit filetype config' })
map('n', '<leader>crp', ':CRProjects<CR>', { desc = 'Edit projects config' })
