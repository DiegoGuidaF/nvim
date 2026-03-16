return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    keys = {
      -- Overwrite standard LazyVim mappings
      { "<leader>H", false }, -- Disable the default 'Shift+h'
      {
        "<leader>a",
        function()
          require("harpoon"):list():add()
        end,
        desc = "Harpoon Add File",
      },
      -- Optional: Ensure the menu is still where you expect it
      {
        "<leader>H",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
      },
    },
  },
}
