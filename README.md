# vimwok-editor-core

A Lua API for opening files, focusing valid buffer handles, saving buffers, and checking project and large-file policies. Add the package to Neovim's runtime path and load `require("nvim_editor_core")`. A profile can supply providers through `setup(opts)`.

`open_file(path, opts)` supports `reuse`, `current`, `tab`, `split` and `vsplit` in `opts.mode`. Optional positions use a one-based `line` and a zero-based byte `col`. Success returns `{ bufnr, winid }` with named fields. Failure returns `nil` and a message.

`require("nvim_editor_core.modal").config(width, height, opts)` returns a centered, rounded floating-window configuration sized in terminal cells. Use `resize(win, update)` to recalculate the layout on terminal resize. The resize handler is removed when the window closes.

<!-- package-keys -->
## Developer profile shortcuts

`<leader>` is Space.

| Key | Mode | Action |
| --- | --- | --- |
| `<leader>xL` | n | Buffer performance mode |
| `<F2>` | n/i | Save file |
<!-- /package-keys -->
