-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Prioritize .git directory over LSP for root detection
-- This fixes gitignored files having the root as / and therefore
-- telescope fuzzy-finder going to / instead of the git root.
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }

-----------------
--- Clipboard ---
-----------------
vim.o.clipboard = "unnamedplus"

local function paste()
  return {
    vim.fn.split(vim.fn.getreg(""), "\n"),
    vim.fn.getregtype(""),
  }
end

-- Copy using OSC 52 so that we can easily copy from server to host but paste using usual way.
-- This fixes issue were paste is locked and notification pops up:
-- " Waiting for OSC 52 response from the terminal. Press Ctrl-C to interrupt...
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = paste,
    ["*"] = paste,
  },
}
