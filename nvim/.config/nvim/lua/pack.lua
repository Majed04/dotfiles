vim.pack.add({
    "https://github.com/bluz71/vim-moonfly-colors",
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/rafamadriz/friendly-snippets",
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/ibhagwan/fzf-lua",
})

---- mini notify ----
require("mini.notify").setup({
	-- only show messages
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

--- mini cmdline completion ---
require("mini.cmdline").setup({
    autocorrect = { enable = false }
})

--- mini surround ---
require("mini.surround").setup()
-- Default Keymaps
-- | `sa` | Add surrounding or Direct with 'saiw' |
-- | `sd` | Delete surrounding |
-- | `sr` | Replace surrounding |
-- | `sf` | Find surrounding (right) |
-- | `sF` | Find surrounding (left) |
-- | `sh` | Highlight surrounding |
-- | `sn` | Update n_lines |
-- | `l` / `n` | as suffix for prev/next |

--- fzf-lua ---
local FzfLua = require("fzf-lua")
FzfLua.setup({})

-- keymaps
vim.keymap.set("n", "<leader>pf", FzfLua.files, { desc = "Fzf find files" })
vim.keymap.set("n", "<leader>pg", FzfLua.live_grep, { desc = "Fzf live grep (search words)" })
vim.keymap.set("n", "<leader>ps", FzfLua.grep_cword, { desc = "Fzf grep word under cursor" })
vim.keymap.set("v", "<leader>ps", FzfLua.grep_visual, { desc = "Fzf grep visual selection" })
vim.keymap.set("n", "<leader>vh", FzfLua.helptags, { desc = "Fzf help" })
vim.keymap.set("n", "<leader>xx", FzfLua.diagnostics_workspace, { desc = "Fzf diagnostics" })
vim.keymap.set("n", "<leader>pk", FzfLua.keymaps, { desc = "Fzf search keymaps" })

--- mini completions --- 
require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
    }
})

--- mini snippets ---
local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = {
        MiniSnippets.gen_loader.from_lang(), -- loads friendly-snippets
    },
})
MiniSnippets.start_lsp_server({ match = false })

--- mini diff and fugitive ---
local MiniDiff = require("mini.diff")
MiniDiff.setup({
	source = MiniDiff.gen_source.git({ index = false }),
})

vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive Full Page New Tab" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff split", })
