-- Use Tab and Shift-Tab to navigate native completion popup
-- (also jumps between snippet placeholders when a snippet is active)
vim.keymap.set({ "i", "s" }, "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>"
  elseif vim.snippet.active({ direction = 1 }) then
    vim.schedule(function() vim.snippet.jump(1) end)
    return ""
  end
  return "<Tab>"
end, { expr = true })

vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-p>"
  elseif vim.snippet.active({ direction = -1 }) then
    vim.schedule(function() vim.snippet.jump(-1) end)
    return ""
  end
  return "<S-Tab>"
end, { expr = true })

-- Expand snippet trigger before the cursor with Ctrl+K
vim.keymap.set("i", "<C-k>", function()
  require("config.snippets").expand()
end, { desc = "Expand snippet" })

-- Confirm item with Enter if popup is visible
vim.keymap.set("i", "<CR>", function()
  return vim.fn.pumvisible() == 1 and "<C-y>" or "<CR>"
end, { expr = true })

-- Calling search function
vim.keymap.set("n", "<leader>g", function()
    vim.cmd("silent grep! " .. vim.fn.input("Grep > "))
    vim.cmd("copen")
end)

-- Save file with Ctrl+S
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>update<CR><Esc>", { desc = "Save file" })

-- Jump backward with Alt+h (or Alt+Left)
vim.keymap.set("n", "<M-h>", "<C-o>", { noremap = true, silent = true, desc = "Jump backward" })
vim.keymap.set("n", "<M-Left>", "<C-o>", { noremap = true, silent = true, desc = "Jump backward" })

-- Jump forward with Alt+l (or Alt+Right)
vim.keymap.set("n", "<M-l>", "<C-i>", { noremap = true, silent = true, desc = "Jump forward" })
vim.keymap.set("n", "<M-Right>", "<C-i>", { noremap = true, silent = true, desc = "Jump forward" })
