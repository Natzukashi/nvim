return {
    {
        'goolord/alpha-nvim',
        event = 'VimEnter',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'nvim-lua/plenary.nvim',
            { 'MaximilianLloyd/ascii.nvim', dependencies = { 'MunifTanjim/nui.nvim' } },
        },
        config = function()
            local alpha = require 'alpha'
            local dashboard = require 'alpha.themes.dashboard'
            local ascii = require 'ascii'

            -- gradient highlights (cyan -> magenta)
            local colors = {
                '#00e5ff',
                '#18c8ff',
                '#3aa6ff',
                '#5f87ff',
                '#8a6bff',
                '#b155ff',
                '#d044f0',
                '#ff3ec8',
            }
            for i, c in ipairs(colors) do
                vim.api.nvim_set_hl(0, 'NeoGrad' .. i, { fg = c, bold = true })
            end
            vim.api.nvim_set_hl(0, 'NeoKey', { fg = '#ff3ec8', bold = true })
            vim.api.nvim_set_hl(0, 'NeoRule', { fg = '#5f87ff' })
            vim.api.nvim_set_hl(0, 'NeoDim', { fg = '#6c7086', italic = true })

            -- header: random anime art from ascii.nvim
            math.randomseed(os.time())

            local function pick_art()
                local pool = {}
                local ok, anime = pcall(function() return ascii.art.anime end)
                if ok and type(anime) == 'table' then
                    for _, sub in pairs(anime) do
                        if type(sub) == 'table' then
                            for _, piece in pairs(sub) do
                                if type(piece) == 'table' then pool[#pool + 1] = piece end
                            end
                        end
                    end
                end
                if #pool == 0 then return ascii.get_random_global() end
                return pool[math.random(#pool)]
            end

            local art = pick_art()

            local width = 0
            for _, l in ipairs(art) do
                width = math.max(width, vim.fn.strdisplaywidth(l))
            end

            local header = { type = 'group', val = {}, opts = { position = 'center' } }
            for i, l in ipairs(art) do
                local pad = width - vim.fn.strdisplaywidth(l)
                local idx = math.max(1, math.min(#colors, math.ceil(i / #art * #colors)))
                table.insert(header.val, {
                    type = 'text',
                    val = l .. string.rep(' ', pad),
                    opts = { hl = 'NeoGrad' .. idx, position = 'center' },
                })
            end

            local function rule(text)
                return {
                    type = 'text',
                    val = text,
                    opts = { hl = 'NeoRule', position = 'center' },
                }
            end

            -- keymaps
            local function btn(key, label, cmd)
                local b = dashboard.button(key, label, cmd)
                b.opts.position = 'center'
                b.opts.width = 46
                b.opts.align_shortcut = 'right'
                b.opts.hl_shortcut = 'NeoKey'
                b.opts.hl = 'NeoGrad4'
                return b
            end

            local buttons = {
                type = 'group',
                val = {
                    btn('f', '󰈞  Find files', '<cmd>Telescope find_files<CR>'),
                    { type = 'padding', val = 1 },
                    btn('r', '󰄉  Recent files', '<cmd>Telescope oldfiles<CR>'),
                    { type = 'padding', val = 1 },
                    btn('g', '󰊄  Live grep', '<cmd>Telescope live_grep<CR>'),
                    { type = 'padding', val = 1 },
                    btn('SPC e', '󰙅  Explorer', '<cmd>lua require("fyler").toggle({ kind = "split_left_most" })<CR>'),
                    { type = 'padding', val = 1 },
                    btn('SPC q', '󰗼  Quit', '<cmd>q<CR>'),
                },
                opts = { spacing = 0 },
            }

            local footer = {
                type = 'text',
                val = '',
                opts = { hl = 'NeoDim', position = 'center' },
            }

            dashboard.config.layout = {
                { type = 'padding', val = 2 },
                header,
                { type = 'padding', val = 1 },
                rule '─────────────  ✦  N E O V I M  ✦  ─────────────',
                { type = 'padding', val = 2 },
                rule '╭──────────────  KEYMAPS  ──────────────╮',
                { type = 'padding', val = 1 },
                buttons,
                { type = 'padding', val = 1 },
                rule '╰────────────────────────────────────────╯',
                { type = 'padding', val = 2 },
                footer,
            }

            alpha.setup(dashboard.config)

            -- live footer: plugin count + startup time
            vim.api.nvim_create_autocmd('User', {
                pattern = 'LazyVimStarted',
                callback = function()
                    local stats = require('lazy').stats()
                    local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
                    footer.val = string.format('⚡ %d/%d plugins loaded in %sms   |   nvim v%s', stats.loaded, stats.count, ms, tostring(vim.version()))
                    pcall(vim.cmd.AlphaRedraw)
                end,
            })
        end,
    },
}
