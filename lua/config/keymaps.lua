vim.keymap.set("n", "<Space>", "<Nop>")
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Toggle back into Terminal mode with <Esc> when in Normal mode inside a terminal
vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "term://*toggleterm#*",
    callback = function(args)
        vim.keymap.set("n", "<Esc>", "<cmd>startinsert<cr>", { buffer = args.buf, silent = true, desc = "Enter terminal mode" })
    end,
})

-- Helper: get sorted toggleterm instances
local function get_terms()
    local ok, term_mod = pcall(require, "toggleterm.terminal")
    if not ok then
        return {}
    end
    local terms = term_mod.get_all(true)
    table.sort(terms, function(a, b)
        return a.id < b.id
    end)
    return terms
end

-- Helper: switch between terminal tabs in the same bottom window
local function cycle_term(delta)
    local terms = get_terms()
    if #terms <= 1 then
        return
    end

    local cur_buf = vim.api.nvim_get_current_buf()
    local cur_idx = 1
    for i, t in ipairs(terms) do
        if t.bufnr == cur_buf then
            cur_idx = i
            break
        end
    end

    local next_idx = ((cur_idx - 1 + delta) % #terms) + 1
    local target = terms[next_idx]
    if target and vim.api.nvim_buf_is_valid(target.bufnr) then
        local win = vim.api.nvim_get_current_win()
        target.window = win
        vim.api.nvim_win_set_buf(win, target.bufnr)
        require("toggleterm.ui").set_winbar(target)
        vim.schedule(function()
            vim.cmd("stopinsert")
        end)
    end
end

-- Toggle bottom terminal (<leader>2)
vim.keymap.set("n", "<leader>2", function()
    local terms = get_terms()
    if #terms == 0 then
        vim.cmd("1ToggleTerm")
        return
    end

    -- If currently focused on a terminal, hide it
    if vim.bo.buftype == "terminal" then
        vim.cmd("ToggleTerm")
        return
    end

    -- If any terminal window is open, toggle it off; otherwise open the first/last active one
    for _, t in ipairs(terms) do
        if t:is_open() then
            t:close()
            return
        end
    end

    terms[1]:open()
end, { desc = "Toggle bottom terminal" })

-- Create a new terminal tab (<leader>t / <leader>T)
local function new_term_tab()
    local terms = get_terms()
    local max_id = 0
    for _, t in ipairs(terms) do
        if t.id > max_id then
            max_id = t.id
        end
    end
    local new_id = max_id + 1

    -- Close any currently open terminal window so only one is shown at a time
    for _, t in ipairs(terms) do
        if t:is_open() then
            t:close()
        end
    end

    vim.cmd(new_id .. "ToggleTerm")
end

vim.keymap.set("n", "<leader>t", new_term_tab, { desc = "New terminal tab" })
vim.keymap.set("n", "<leader>T", new_term_tab, { desc = "New terminal tab" })

-- Context-aware <leader><Left> / <leader><Right>
vim.keymap.set("n", "<leader><Right>", function()
    if vim.bo.buftype == "terminal" then
        cycle_term(1)
    else
        vim.cmd("BufferLineCycleNext")
    end
end, { desc = "Next buffer or terminal tab" })

vim.keymap.set("n", "<leader><Left>", function()
    if vim.bo.buftype == "terminal" then
        cycle_term(-1)
    else
        vim.cmd("BufferLineCyclePrev")
    end
end, { desc = "Previous buffer or terminal tab" })

-- Smart close (<leader>w / <leader>W)
local function smart_close()
    local cur_buf = vim.api.nvim_get_current_buf()

    -- 1. If focused on a terminal, close that terminal tab
    if vim.bo[cur_buf].buftype == "terminal" then
        local terms = get_terms()
        local remaining = vim.tbl_filter(function(t)
            return t.bufnr ~= cur_buf
        end, terms)

        if #remaining > 0 then
            local _, cur_term = require("toggleterm.terminal").identify(vim.api.nvim_buf_get_name(cur_buf))
            if cur_term then
                cur_term.close_on_exit = false
                cur_term.window = nil
            end
            local win = vim.api.nvim_get_current_win()
            remaining[1].window = win
            vim.api.nvim_win_set_buf(win, remaining[1].bufnr)
            require("toggleterm.ui").set_winbar(remaining[1])
            vim.schedule(function()
                vim.cmd("stopinsert")
            end)
        end

        vim.api.nvim_buf_delete(cur_buf, { force = true })
        return
    end

    -- 2. If focused on Neo-tree, jump back to your main code window first
    if vim.bo[cur_buf].filetype == "neo-tree" then
        vim.cmd("wincmd p")
        cur_buf = vim.api.nvim_get_current_buf()
    end

    -- 3. Only operate on normal file buffers
    if vim.bo[cur_buf].buftype ~= "" then
        return
    end

    -- 4. Auto-save if the file has unsaved changes and a valid file path
    if vim.bo[cur_buf].modified and vim.bo[cur_buf].modifiable and vim.api.nvim_buf_get_name(cur_buf) ~= "" then
        vim.cmd("silent! update")
    end

    -- 5. Find all other open, listed file buffers
    local listed_bufs = vim.tbl_filter(function(b)
        return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and b ~= cur_buf
    end, vim.api.nvim_list_bufs())

    -- 6. Switch to another buffer first (or create a blank one) so the window stays open
    if #listed_bufs > 0 then
        vim.cmd("BufferLineCyclePrev")
    else
        vim.cmd("enew")
    end

    -- 7. Safely delete the original buffer
    vim.api.nvim_buf_delete(cur_buf, { force = false })
end

-- leader 1 focus tree
vim.keymap.set("n", "<leader>1", "<cmd>Neotree focus<cr>")

-- Focus code window on ESC from NeoTree
vim.api.nvim_create_autocmd("FileType", {
    pattern = "neo-tree",
    callback = function(args)
        vim.keymap.set("n", "<Esc>", function()
            for _, win in ipairs(vim.api.nvim_list_wins()) do
                local buf = vim.api.nvim_win_get_buf(win)
                if vim.bo[buf].buftype == "" then
                    vim.api.nvim_set_current_win(win)
                    return
                end
            end
            vim.cmd("wincmd p")
        end, { buffer = args.buf, silent = true })
    end,
})


vim.keymap.set("n", "<leader>w", smart_close, { desc = "Save and close current buffer or terminal tab" })
vim.keymap.set("n", "<leader>W", smart_close, { desc = "Save and close current buffer or terminal tab" })
