-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-- -- Fix for Flatten/RPC: Automatically handle swap files
vim.api.nvim_create_autocmd("SwapExists", {
  pattern = "*",
  callback = function()
    -- If a swap file exists, simply open the file in 'Edit' mode
    -- without showing the disruptive menu that breaks remote opening.
    vim.v.swapchoice = "e"

    -- Optional: notify you that this happened
    vim.schedule(function()
      vim.notify("Swap file found. Opened in Edit mode.", vim.log.levels.WARN)
    end)
  end,
})

-- Do not warn on unused variables for .env files
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = ".env*",
  callback = function(ev)
    vim.diagnostic.enable(false, { bufnr = ev.buf })
  end,
})
