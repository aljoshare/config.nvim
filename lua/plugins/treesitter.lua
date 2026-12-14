-- nvim-treesitter main branch (rewrite) API:
-- does not support lazy-loading, and highlighting/indent are enabled via autocmds.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "bash",
        "c",
        "diff",
        "go",
        "gomod",
        "gosum",
        "json",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "rust",
        "toml",
        "vim",
        "vimdoc",
        "yaml",
      }

      -- Install missing parsers (no-op for installed ones); wait for completion
      require("nvim-treesitter").install(parsers):wait(300000)

      -- Enable treesitter highlighting and indentation for every buffer
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "*",
        callback = function(args)
          -- start() errors for filetypes without a parser
          pcall(vim.treesitter.start, args.buf)
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
