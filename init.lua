-- Define the plugin installation path (optional)
local install_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'

-- Install packer.nvim if not already installed
if vim.fn.empty(vim.fn.glob(install_path)) > 0 then
    vim.cmd('!git clone https://github.com/wbthomason/packer.nvim ' .. install_path)
    vim.cmd('packadd packer.nvim') -- Load packer.nvim after installation
end

-- Initialize packer
require('packer').startup(function()
    -- LSP configurations for Neovim
    use 'neovim/nvim-lspconfig'
    -- use 'jghauser/markdown.nvim' -- Official markdown.nvim plugin
    -- LuaLine
    use 'nvim-lualine/lualine.nvim'

    -- Smooth Cursor animation
    use {
      'sphamba/smear-cursor.nvim',
      config = function()
        require('smear_cursor').setup({
          smear_between_buffers = true,
          smear_between_neighbor_lines = true,
          scroll_buffer_space = true,
          smear_insert_mode = true,
          legacy_computing_symbols_support = false,

          -- real color instead of terminal overriding it
          cursor_color = "#d3cdc3",

          -- animation tuning
          animation_speed = 120,
          animation_interval = 8,
          distance_stop_animating = 0.1,
          distance_stop_animating_vertical_bar = 0.2,
          min_horizontal_distance_smear = 1,
          min_vertical_distance_smear = 1,
        })

        require('smear_cursor').enabled = true
      end
    }

    -- Startup Screen
    use 'goolord/alpha-nvim'

    -- Latex
    -- use 'lervag/vimtex'

    -- Autocompletion framework
    use 'hrsh7th/nvim-cmp'
    use 'hrsh7th/cmp-nvim-lsp'     -- LSP source for nvim-cmp
    use 'hrsh7th/cmp-buffer'       -- Buffer source for nvim-cmp
    use 'hrsh7th/cmp-path'         -- Path source for nvim-cmp
    use 'hrsh7th/cmp-cmdline'      -- Command line source for nvim-cmp
    use 'saadparwaiz1/cmp_luasnip' -- Snippets source for nvim-cmp
    use 'L3MON4D3/LuaSnip'         -- Snippet engine

    -- Add your plugin configurations here
    use 'vimwiki/vimwiki'

    -- Telescope
    use 'nvim-telescope/telescope.nvim'
    use 'nvim-lua/plenary.nvim'

    -- Add nvim-toggleterm.lua plugin
    use {
        'akinsho/nvim-toggleterm.lua',
        config = function()
            require("toggleterm").setup{
                size = 10,
                open_mapping = [[<leader>t]],
                shading_factor = 2,
                direction = 'horizontal',
                float_opts = {
                    border = 'curved',
                },
            }
        end
    }

end)
vim.cmd('filetype plugin indent on')

-- Smooth Cursor animation
vim.cmd("command! SmearToggle lua require('smear_cursor').toggle()")


-- Set the background
-- vim.o.background = "light"
vim.o.background = "dark"
-- Set the colorscheme
-- vim.cmd('colorscheme lackluster-night')
-- vim.cmd('colorscheme falcon')
-- vim.cmd('colorscheme pablo')
-- vim.cmd('colorscheme gruvbox')
-- vim.cmd('colorscheme everforest')
-- vim.cmd('colorscheme catppuccin-macchiato')
vim.cmd('colorscheme rose-pine')
-- vim.cmd('colorscheme kanagawa')
-- vim.cmd('colorscheme zenburn')

-- Underline
-- vim.api.nvim_set_hl(0, "CursorLine", { underline = true })
-- vim.api.nvim_set_hl(0, "CursorLineNr", { underline = true })


-- Set tabs and spaces
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Enable line numbers
vim.wo.number = true

-- Enable relative line numbers
vim.wo.relativenumber = true

-- Highlight current line
vim.wo.cursorline = true

-- Enable mouse support
vim.o.mouse = 'a'

-- Block cursor
-- vim.o.guicursor = 'n-v-c:block'
-- smooth cursor
-- vim.opt.guicursor = "n:block,i:ver25,v:hor20,r-cr:hor20,o:hor50"
vim.opt.guicursor = "n:block,i:block,v:block,r-cr:block,o:block"


-- later optional
-- vim.opt.termguicolors = true

--Set <leader> to <Space>
--vim.g.mapleader = ' '

-- Map :WQ to :wq
--vim.cmd([[command! -nargs=0 WQ wq]])

-- init.lua
-- Set keybindings
vim.api.nvim_set_keymap('n', ',ff', '<cmd>Telescope find_files<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', ',fb', '<cmd>Telescope buffers<cr>', { noremap = true, silent = true })
-- Example key mapping for toggleterm
vim.api.nvim_set_keymap('n', '<leader>t', '<cmd>ToggleTerm<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', ',fg', "<cmd>Telescope live_grep<cr>", { noremap = true, silent = true })

-- Zathura Latex
vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_compiler_method = 'latexmk'

-- nvim-cmp setup for autocompletion
local cmp = require'cmp'
cmp.setup({
    snippet = {
        expand = function(args)
            require('luasnip').lsp_expand(args.body) -- Enable LuaSnip for snippets
        end,
    },
    mapping = {
        ['<C-n>'] = cmp.mapping.select_next_item(),
        ['<C-p>'] = cmp.mapping.select_prev_item(),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.close(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Confirm selection
    },
    sources = {
        { name = 'nvim_lsp' },  -- LSP suggestions
        { name = 'buffer' },    -- Buffer suggestions
        { name = 'path' },      -- Path suggestions
    },
})

-- LSP Setup using the new vim.lsp.start API
local capabilities = require('cmp_nvim_lsp').default_capabilities(vim.lsp.protocol.make_client_capabilities())

-- Common on_attach function
local on_attach = function(client, bufnr)
    local opts = { noremap=true, silent=true }
    -- Key mappings for LSP
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
end

-- Configure clangd using the new API
vim.api.nvim_create_autocmd('FileType', {
    pattern = {'c', 'cpp', 'objc', 'objcpp'},
    callback = function()
        vim.lsp.start({
            name = 'clangd',
            cmd = {'clangd'},
            capabilities = capabilities,
            on_attach = on_attach,
            root_dir = vim.fs.dirname(vim.fs.find({'compile_commands.json', '.git'}, { upward = true })[1]),
        })
    end,
})

-- Load the plugin
require('lualine').setup {
  options = {
    theme = 'auto',  -- Changed from undefined variable to 'auto'
    section_separators = {'', ''},  -- Set section separators
    component_separators = {'', ''}, -- Set component separators
  },
  sections = {
    lualine_a = {'mode'},       -- Left section: show current mode (e.g., INSERT, NORMAL)
    lualine_b = {'branch'},     -- Show Git branch
    lualine_c = {'filename'},   -- Show filename
    lualine_x = {'encoding', 'fileformat'}, -- Show encoding and file format
    lualine_y = {'progress'},   -- Show line and column number
    lualine_z = {'location'},   -- Show the current cursor position
  },
  inactive_sections = {
    lualine_a = {'mode'},       -- Left section: show current mode even when inactive
    lualine_b = {'branch'},     -- Show Git branch even when inactive
    lualine_c = {'filename'},   -- Show filename
    lualine_x = {'encoding'},   -- Show encoding
    lualine_y = {'progress'},   -- Show progress
    lualine_z = {'location'},   -- Show cursor position
  },
  extensions = {'fugitive'},    -- Optional: Extensions (e.g., Git integration)
}

-- Vimwiki
vim.g.vimwiki_list = {
    {
        path = '~/vimwiki/',
        syntax = 'markdown',
        ext = '.md',
    }
}

-- Main Startup Screen customization
local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')

-- Custom header (you can use ASCII art here)
dashboard.section.header.val = {
    "⠛⠛⣿⣿⣿⣿⣿⡷⢶⣦⣶⣶⣤⣤⣤⣀⠀⠀⠀",
    "⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀",
    "⠀⠀⠀⠉⠉⠉⠙⠻⣿⣿⠿⠿⠛⠛⠛⠻⣿⣿⣇⠀",
    "⠀⠀⢤⣀⣀⣀⠀⠀⢸⣷⡄⠀⣁⣀⣤⣴⣿⣿⣿⣆",
    "⠀⠀⠀⠀⠹⠏⠀⠀⠀⣿⣧⠀⠹⣿⣿⣿⣿⣿⡿⣿",
    "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠛⠿⠇⢀⣼⣿⣿⠛⢯⡿⡟",
    "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠦⠴⢿⢿⣿⡿⠷⠀⣿⠀",
    "⠀⠀⠀⠀⠀⠀⠀⠙⣷⣶⣶⣤⣤⣤⣤⣤⣶⣦⠃⠀",
    "⠀⠀⠀⠀⠀⠀⠀⢐⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀",
    "⠀⠀⠀⠀⠀⠀⠀⠈⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀",
    "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠻⢿⣿⣿⣿⣿⠟",
}

-- Custom buttons (e.g., New File, Recent Files, etc.)
dashboard.section.buttons.val = {
    dashboard.button("n", "  New File", ":ene<CR>"),
    dashboard.button("r", "🕘 Recent Files", ":Telescope oldfiles<CR>"),
    dashboard.button("f", "🔍 Find File", ":Telescope find_files<CR>"),
    dashboard.button("q", "  Quit", ":qa<CR>")
}

-- Step 1: Define a list of footer messages
local footers = {
  "Hi how the goddamn hell are you !!",
  "Neovim - Your Development Powerhouse!",
  "Keep calm and code in Neovim.",
}

-- Step 2: Pick a random footer
math.randomseed(os.time())  -- Seed the random number generator
local random_footer = footers[math.random(#footers)]

-- Step 3: Set up the dashboard
dashboard.section.footer.val = random_footer

-- Apply the configuration
alpha.setup(dashboard.opts)


-- Zig LSP using vim.lsp.start()
vim.api.nvim_create_autocmd("FileType", {
    pattern = "zig",
    callback = function()
        vim.lsp.start({
            name = "zls",
            cmd = { "zls" },  -- Make sure zls is in PATH
            capabilities = capabilities,
            on_attach = on_attach,
            root_dir = vim.fs.dirname(
                vim.fs.find({ "zls.json", ".git" }, { upward = true })[1]
            ),
        })
    end,
})

-- Folding
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99
