-- Auto-save on buffer switch
vim.api.nvim_create_autocmd("BufLeave", {
    callback = function()
        if vim.bo.modified and vim.bo.modifiable and vim.fn.expand("%:p") ~= "" and vim.bo.buftype == "" then
            vim.cmd("silent! update")
        end
    end,
})
