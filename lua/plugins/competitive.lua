return {
    'xeluxee/competitest.nvim',
    dependencies = 'MunifTanjim/nui.nvim',
    cmd = 'CompetiTest',
    keys = {
        { '<leader>cpr', '<cmd>CompetiTest run<cr>', desc = 'CompetiTest Run' },
        { '<leader>cpa', '<cmd>CompetiTest add_testcase<cr>', desc = 'CompetiTest Add Testcase' },
        { '<leader>cpe', '<cmd>CompetiTest edit_testcase<cr>', desc = 'CompetiTest Edit Testcase' },
        { '<leader>cpp', '<cmd>CompetiTest receive problem<cr>', desc = 'CompetiTest Receive Problem' },
    },
    opts = {
        received_files_extension = 'py', -- Default to .py when downloading problems
        run_command = {
            python = { exec = 'python3', args = { '$(FNAME)' } }, -- Change to "uv" with args = { "run", "$(FNAME)" } if preferred
        },
    },
}
