local M = { api_version = 1 }
local options = {}

function M.setup(opts)
    options = opts or {}
end

function M.is_large(buf)
    if options.is_large then return options.is_large(buf) end
    if not vim.api.nvim_buf_is_loaded(buf) then return false end
    local lines = vim.api.nvim_buf_line_count(buf)
    return lines > 30000 or vim.api.nvim_buf_get_offset(buf, lines) > 2 * 1024 * 1024
end

function M.check_buffer(buf)
    if options.check_buffer then return options.check_buffer(buf) end
end

function M.save_buffer(buf, path)
    if options.save_buffer then return options.save_buffer(buf, path) end
    return require("nvim_editor_core.safe_save").write_buffer(buf, path)
end

function M.safe_root(root)
    if not root then return nil end
    if options.safe_root then return options.safe_root(root) end
    local normalized = vim.fs.normalize(vim.uv.fs_realpath(root) or root)
    if normalized == "/" or normalized == vim.env.HOME or normalized == "/tmp" then return nil end
    return root
end

local open_commands = { reuse = "drop", current = "edit", tab = "tabedit", split = "split", vsplit = "vsplit" }

function M.open_file(path, opts)
    opts = opts or {}
    local mode = opts.mode or "reuse"
    local command = assert(open_commands[mode], "Unknown way to open a file")
    local ok, err
    if mode == "reuse" and options.open_file then
        ok, err = options.open_file(path)
    else
        ok, err = pcall(vim.cmd, command .. " " .. vim.fn.fnameescape(path))
    end
    if not ok then return nil, err or "File open cancelled" end
    local win, buf = vim.api.nvim_get_current_win(), vim.api.nvim_get_current_buf()
    if opts.line then
        local line = math.max(1, math.min(opts.line, vim.api.nvim_buf_line_count(buf)))
        local text = vim.api.nvim_buf_get_lines(buf, line - 1, line, false)[1]
        vim.api.nvim_win_set_cursor(win, { line, math.max(0, math.min(opts.col or 0, #text)) })
    end
    return { bufnr = buf, winid = win }
end

function M.focus_buffer(buf)
    if options.focus_buffer then return options.focus_buffer(buf) end
    if not vim.api.nvim_buf_is_valid(buf) then return false, "Buffer is no longer valid" end
    local win = vim.fn.bufwinid(buf)
    if win ~= -1 then return pcall(vim.api.nvim_set_current_win, win) end
    return pcall(vim.api.nvim_win_set_buf, 0, buf)
end

return M
