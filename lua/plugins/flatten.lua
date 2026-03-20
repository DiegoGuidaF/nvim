return {
  "willothy/flatten.nvim",
  lazy = false,
  priority = 1001,
  opts = {
    window = {
      open = "smart", -- Open in current window, or split if modified
    },
    block_for = {
      gitcommit = true,
      gitrebase = true,
    },
  },
  init = function()
    -- If running as a nested instance, disable the dashboard to prevent
    -- it from interrupting flatten's automatic quit command.
    if vim.env.NVIM ~= nil then
      -- Disable Alpha / Dashboard-nvim (Older LazyVim)
      vim.g.dashboard_disable = true

      -- Disable Snacks.dashboard (LazyVim 0.10+)
      vim.api.nvim_create_autocmd("User", {
        pattern = "SnacksDashboardOpened",
        callback = function()
          vim.cmd("qa!")
        end,
      })
    end
  end,
}
