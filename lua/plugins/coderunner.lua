return {
    {
        'CRAG666/code_runner.nvim',
        cmd = { 'RunCode', 'RunFile', 'RunProject', 'RunClose', 'CRFiletype', 'CRProjects' },
        opts = {
            mode = 'snacks',
            better_term = {
                clean = false,
                number = 10,
            },
            filetype = {
                python = 'python3 -u',
                c = 'cd $dir && gcc $fileName -o $fileNameWithoutExt -lm && $dir/$fileNameWithoutExt',
            },
        },
    },
}
