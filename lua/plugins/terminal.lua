return {
  -- 2. ToggleTerm Configuration
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    keys = {
      -- Global toggle with Spanish-friendly toggle: Leader + Tab
      { "<Leader><Tab>", "<cmd>ToggleTerm<cr>", desc = "Toggle Terminal" },
      -- Quick access to specific terminal indices
      -- Spanish Keyboard Alt + Number to jump to terminal index
      { "g1", "<cmd>1ToggleTerm<cr>", mode = { "n", "t" }, desc = "Terminal 1" },
      { "g2", "<cmd>2ToggleTerm<cr>", mode = { "n", "t" }, desc = "Terminal 2" },
      { "g3", "<cmd>3ToggleTerm<cr>", mode = { "n", "t" }, desc = "Terminal 3" },
      { "g4", "<cmd>4ToggleTerm<cr>", mode = { "n", "t" }, desc = "Terminal 4" },
      { "g5", "<cmd>5ToggleTerm<cr>", mode = { "n", "t" }, desc = "Terminal 5" },
      -- Vertical terminal for side-by-side work
      {
        "<leader>tv",
        "<cmd>ToggleTerm direction=vertical size=100<cr>",
        desc = "Vertical Terminal",
      },
      -- Toggle terminal fullscreen
      {
        "<leader>tf",
        "<cmd>ToggleTerm direction=float float_opts={width=10000,height=10000}<cr>",
        desc = "ToggleTerm Float (Fullscreen)",
      },
      {
        "<leader>th",
        "<cmd>ToggleTerm direction=horizontal size=150<cr>",
        desc = "Horizontal Float",
      },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      open_mapping = [[<C-->]],
      hide_numbers = true,
      shade_terminals = true,
      start_in_insert = true,
      insert_mappings = true, -- keys work in insert mode
      -- crucial for multiplexer feel: persists terminal process even when closed
      persist_mode = true,
      persist_size = true,
      direction = "horizontal",
      close_on_exit = true, -- Close window when terminal process exits
      auto_scroll = false,
      shell = vim.o.shell, -- Use your default shell (zsh)
      -- This ensures that if you open a file from toggleterm, it knows where to go
      on_open = function(term)
        vim.cmd("startinsert!")
        -- Prevent cursor from jumping around on open
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    },
  },
}
