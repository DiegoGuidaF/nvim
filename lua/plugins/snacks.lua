local exclude_patterns = {
  ".git",
  "node_modules",
  "__pycache__",
  "venv",
  ".venv",
  "env",
  ".next",
  "dist",
  "build",
  ".nuxt",
  ".svelte-kit",
  "out",
  ".docker",
  ".pytest_cache",
  ".vscode-test",
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      terminal = { enabled = false },
      explorer = {
        replace_netrw = true, -- Ensure it replaces standard file browser
      },
      picker = {
        matcher = {
          fuzzy = true, -- use fuzzy matching
          history_bonus = true, -- give more weight to chronological order
          frecency = true, -- frecency bonus
        },
        sources = {
          recent = {
            hidden = true, -- Show .env, .gitignore
            ignored = true, -- Show node_modules (git ignored)
            exclude = exclude_patterns,
          },
          explorer = {
            hidden = true, -- Show .env, .gitignore
            ignored = true, -- Show node_modules (git ignored)
            exclude = exclude_patterns,
          },
          -- Apply to file search as well (<leader><space>)
          files = {
            hidden = true,
            ignored = true,
            exclude = exclude_patterns,
          },
        },
      },
    },
  },
}
