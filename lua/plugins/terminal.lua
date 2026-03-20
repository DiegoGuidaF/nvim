return {
  -- 2. ToggleTerm Configuration
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec", "ToggleTermToggleAll" },
    keys = {
      -- Global toggle with Spanish-friendly toggle: Leader + Tab
      { "<Leader><Tab>", "<cmd>ToggleTerm<cr>", desc = "Toggle Terminal" },

      -- Quick access to specific terminal indices
      -- Spanish Keyboard Alt + Number to jump to terminal index
      { "g1", "<cmd>1ToggleTerm<cr>", mode = { "n" }, desc = "Terminal 1" },
      { "g2", "<cmd>2ToggleTerm<cr>", mode = { "n" }, desc = "Terminal 2" },
      { "g3", "<cmd>3ToggleTerm<cr>", mode = { "n" }, desc = "Terminal 3" },
      { "g4", "<cmd>4ToggleTerm<cr>", mode = { "n" }, desc = "Terminal 4" },
      { "g5", "<cmd>5ToggleTerm<cr>", mode = { "n" }, desc = "Terminal 5" },

      --  Layouts
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Vertical Terminal" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal Float" },
      -- Toggle terminal fullscreen
      { "<leader>tf", "<cmd>ToggleTerm direction=tab<cr>", desc = "Fullscreen Terminal (Tab)" },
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
      start_in_insert = false,
      insert_mappings = true, -- keys work in insert mode
      -- crucial for multiplexer feel: persists terminal process even when closed
      persist_mode = true,
      persist_size = true,
      direction = "horizontal",
      close_on_exit = true, -- Close window when terminal process exits
      auto_scroll = false,
      shell = vim.o.shell, -- Use your default shell (zsh)
    },
  },
}
