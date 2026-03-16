-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Improve native terminal handling (aside of the one from Snacks)
-- vim.api.nvim_command("autocmd TermOpen * startinsert") -- starts in insert mode
-- vim.api.nvim_command("autocmd TermOpen * setlocal nonumber") -- no numbers
-- vim.api.nvim_command("autocmd TermEnter * setlocal signcolumn=no") -- no sign column

vim.keymap.set("t", "<esc>", "<C-\\><C-n>") -- esc to exit insert mode

-- Map Double Tab to "Recent Files" picker
vim.keymap.set("n", "<Tab><Tab>", function()
  -- This uses LazyVim's smart picker wrapper (auto-selects Snacks or Telescope)
  -- "oldfiles" is the standard name for Recent Files
  LazyVim.pick("oldfiles")()
end, { desc = "Recent Files" })

-- Remove Leader + Tab from managing tabs to toggling term
vim.keymap.del("n", "<Leader><Tab>")

-- Map Backspace to switch to last buffer
vim.keymap.set("n", "<BS>", "<C-6>", { desc = "Switch to last buffer" })
