
-- helper function for custom emacs-like move text line up or down
local st = { t = 0, n = 0 }
local function mv(dir)
  local now = vim.loop.hrtime()
  st.n = (now - st.t < 4e8) and st.n + 1 or 1  -- 400ms window
  st.t = now
  if dir == "up" then
    vim.cmd("m .-" .. (st.n + 1))
  else
    vim.cmd("m .+" .. st.n)
  end
end

-- setup leader and local leader
vim.g.mapleader = " "
vim.g.maplocalleader = ";"

-- source current file
vim.keymap.set("n", "<Leader> ", ":update<CR> :source<CR>", { desc = "Source current lua file" })

-- format
-- vim.keymap.set("n", "<Leader>lf", vim.lsp.buf.format, { desc = "Format buffer with available lsp" })

-- easy copy/cut/paste from system clipboard
vim.keymap.set({ "n", "v", "x" }, "<Leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set({ "n", "v", "x" }, "<Leader>d", '"+d', { desc = "Cut to system clipboard" })
vim.keymap.set({ "n", "v", "x" }, "<Leader>p", '"+p', { desc = "Paste from system clipboard" })

vim.keymap.set("n", "<Leader>k", function() mv("up") end, { desc = "Move line up, accel" })
vim.keymap.set("n", "<Leader>j", function() mv("down") end, { desc = "Move line down, accel" })

-- better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

vim.keymap.set("n", "<Leader>s", ":vsplit<CR>", { desc = "split pane right" })

-- file exploring

-- Copy Full File-Path
vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end)
