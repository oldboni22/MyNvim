return {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
        require("toggleterm").setup({
            size = function()
                return math.floor(vim.o.lines * 0.3)
            end,
            direction = "horizontal",
            start_in_insert = true,
            persist_mode = false,
            persist_size = true,
            close_on_exit = true,
            shade_terminals = false,
            winbar = {
                enabled = true,
                name_formatter = function(term)
                    return string.format(" %d: %s ", term.id, term:_display_name())
                end,
            },
            on_open = function(term)
                require("toggleterm.ui").set_winbar(term)
            end,
        })
    end,
}
