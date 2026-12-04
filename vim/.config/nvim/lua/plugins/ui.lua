return {
  {
    "davidmh/mdx.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },
  {
    -- 安定版 master ブランチ + classic configs API。
    -- (元の不具合は configs API を main ブランチ上で使っていた点。master では ensure_installed が
    --  正しく機能し、:TSUpdate も導入済みパーサのみを更新する。)
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "query",
        "bash",
        "python",
        "javascript",
        "typescript",
        "tsx",
        "go",
        "rust",
        "json",
        "yaml",
        "toml",
        "hcl",
        "markdown",
        "markdown_inline",
      },
      sync_install = false,
      auto_install = true,
      highlight = { enable = true },
      -- markdown ではコードブロック内（mermaid 等の injection）で Enter ごとに字下げが増えるため無効化
      indent = { enable = true, disable = { "markdown", "mdx" } },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
      vim.filetype.add({
        extension = {
          tofu = "terraform",
          mdx = "mdx",
          jsx = "javascriptreact",
        },
      })
    end,
  },
  {
    "shellRaining/hlchunk.nvim",
    lazy = true,
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("hlchunk").setup({
        chunk = {
          enable = true,
          use_treesitter = true,
          notify = false,
          textobject = "",
          chars = {
            horizontal_line = "─",
            vertical_line = "│",
            left_top = "╭",
            left_bottom = "╰",
            right_arrow = ">",
          },
        },
        line_num = {
          enable = false,
        },
        indent = {
          enable = true,
          chars = { "│" },
        },
      })
    end,
  },
  --trailing space
  {
    "bronson/vim-trailing-whitespace",
  },
  -- scroll view
  {
    "dstein64/nvim-scrollview",
    event = { "BufReadPre", "BufNewFile" },
  },
  -- hightlight
  {
    "dominikduda/vim_current_word",
    lazy = false,
    config = function()
      vim.g["current_word#highlight_delay"] = 100
      vim.g["current_word#highlight_twins"] = 1
      vim.g["current_word#enabled"] = 1
      vim.cmd([[highlight CurrentWord guibg=#45475a guifg=NONE ctermbg=238]])
      vim.cmd([[highlight CurrentWordTwins guibg=#585b70 guifg=NONE ctermbg=240]])
    end,
  },

  --render-markdown
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons", "echasnovski/mini.icons" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
}
