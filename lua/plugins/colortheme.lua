return {
    'catppuccin/nvim',
    lazy = false,
    priority = 1000,
    name = 'catppuccin',
    config = function()
        require('catppuccin').setup({
            flavour = 'mocha',
            -- NOTE: transparent_background = true should also make Neovim's main window transparent,
            -- but the custom toggle handles it more reliably for your specific case.
            transparent_background = true,
            integrations = {
                -- We must ensure neotree integration is enabled
                nvimtree = false, -- NeoTree is a different plugin than nvim-tree
                -- NeoTree needs no specific catppuccin integration, but it's good practice
                -- to check if it respects Normal or NonText groups.
            },
        })

        -- Load the colorscheme first
        vim.cmd.colorscheme 'catppuccin'

        -- Toggle Background Transparency (Updated for NeoTree)
        local bg_transparent = true

        local toggle_transparency = function()
            bg_transparent = not bg_transparent
            if bg_transparent then
                -- Set transparency for main editor, inactive windows, and NeoTree
                vim.cmd [[
                    highlight Normal guibg=none
                    highlight NormalNC guibg=none
                    highlight NeoTreeNormal guibg=none
                    highlight NeoTreeNormalNC guibg=none
                    highlight NeoTreeFloat guibg=none
                ]]
            else
                -- Reload the colorscheme to restore the solid background colors
                vim.cmd [[colorscheme catppuccin]]
            end
        end

        vim.keymap.set('n','<leader>bg', toggle_transparency, { noremap = true, silent = true, desc = 'Toggle Background Transparency' })
    end
}
