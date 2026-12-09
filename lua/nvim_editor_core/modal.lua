local M = {}

-- Width and height are content dimensions. Keep room for the border and command line.
function M.config(width, height, opts)
    opts = opts or {}
    local columns = vim.o.columns
    local lines = vim.o.lines - vim.o.cmdheight
    width = math.max(1, math.min(width, columns - 4))
    height = math.max(1, math.min(height, lines - 4))
    return vim.tbl_extend("force", {
        relative = "editor", style = "minimal", border = "rounded",
        width = width, height = height,
        row = math.max(0, math.floor((lines - height - 2) / 2)),
        col = math.max(0, math.floor((columns - width - 2) / 2)),
        title_pos = opts.title and "center" or nil,
        footer_pos = opts.footer and "center" or nil,
    }, opts)
end

function M.resize(win, update)
    local resize = vim.api.nvim_create_autocmd("VimResized", {
        callback = function() if vim.api.nvim_win_is_valid(win) then update() end end,
    })
    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(win), once = true,
        callback = function() vim.api.nvim_del_autocmd(resize) end,
    })
end

return M
