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
}
