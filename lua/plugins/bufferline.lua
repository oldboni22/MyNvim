return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
        require("bufferline").setup({
            options = {
                indicator = {
                    style = "underline",
                },

                mode = "buffers",
                separator_style = "thin",
                show_buffer_close_icons = false,
                close_button_visible = false,
                show_close_icon = false,
                always_show_bufferline = true,
                diagnostics = "nvim_lsp",
            },
        })
    end,
}
