return {
  "JoosepAlviste/nvim-ts-context-commentstring",
  event = "VeryLazy",
  init = function()
    vim.g.skip_ts_context_commentstring_module = true
  end,
  config = function()
    require("ts_context_commentstring").setup({ enable_autocmd = false })

    -- Make Neovim's built-in commenting ask the plugin for the commentstring
    local get_option = vim.filetype.get_option
    vim.filetype.get_option = function(filetype, option)
      return option == "commentstring"
        and require("ts_context_commentstring.internal").calculate_commentstring()
        or get_option(filetype, option)
    end

    -- Space + / to toggle comments
    vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment" })
    vim.keymap.set("x", "<leader>/", "gc", { remap = true, desc = "Toggle comment" })
  end,
}
