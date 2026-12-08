return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- Force the tree-sitter CLI to use GCC instead of cl.exe
    vim.env.CC = "gcc"

    require("nvim-treesitter").install({
      "javascript", "typescript", "tsx", "json", "html", "css",
      "lua", "markdown", "markdown_inline", "bash",
    })
    -- Enable highlighting for any filetype that has a parser
    vim.api.nvim_create_autocmd("FileType", {
      callback = function() pcall(vim.treesitter.start) end,
    })
  end,
}
