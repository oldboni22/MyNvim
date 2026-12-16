return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    config = function()
        require("neo-tree").setup({
            close_if_last_window = false,
            filesystem = {
                follow_current_file = {
                    enabled = true,
                },
                use_libuv_file_watcher = true,
                hijack_netrw_behavior = "open_default",
            },
            window = {
                width = 32,
                mappings = {
                    ["<cr>"] = "open",
                    ["<leader>n"] = "add",
                    ["<leader>n"] = "add",
                    ["<leader>d"] = "delete",
                    ["<leader>D"] = "delete",
                },
            }

        })
    end,
}
