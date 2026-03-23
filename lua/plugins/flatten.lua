local saved_terminal

return {
  "willothy/flatten.nvim",
  lazy = false,
  priority = 1001,
  opts = {
    window = {
      -- Change this to 'current'. We will close the terminal first,
      -- so the 'current' window will safely become your main code editor window.
      open = "current",
    },
    hooks = {
      pre_open = function()
        -- 1. Grab the terminal
        local term_status, term = pcall(require, "toggleterm.terminal")
        if term_status then
          local termid = term.get_focused_id()
          saved_terminal = term.get(termid)
        end

        -- 2. CLOSE the terminal BEFORE the file opens
        -- This immediately returns focus to your main Neovim split
        if saved_terminal then
          saved_terminal:close()
        end
      end,

      -- Accept the older positional arguments to avoid the table/nil crash
      post_open = function(bufnr, winnr, ft, is_blocking)
        -- The file is now safely open in your main split.
        -- If we have a valid winnr, ensure we are focused on it.
        if winnr and type(winnr) == "number" and vim.api.nvim_win_is_valid(winnr) then
          vim.api.nvim_set_current_win(winnr)
        end
      end,

      block_end = function()
        vim.schedule(function()
          if saved_terminal then
            saved_terminal:open()
            saved_terminal = nil
          end
        end)
      end,
    },
  },
}
