local M = {}

function M.config()
    require("codeium").setup({
        -- Optionally disable cmp source if using virtual text only
      enable_cmp_source = false,
      virtual_text = {
          enabled = true,

          -- 仅通过插入模式下的 Ctrl-G a 请求 AI 补全。
          manual = true,
          -- A mapping of filetype to true or false, to enable virtual text.
          filetypes = {},
          -- Whether to enable virtual text of not for filetypes not specifically listed above.
          default_filetype_enabled = true,
          -- Priority of the virtual text. This usually ensures that the completions appear on top of
          -- other plugins that also add virtual text, such as LSP inlay hints, but can be modified if
          -- desired.
          virtual_text_priority = 65535,
          -- Set to false to disable all key bindings for managing completions.
          map_keys = true,
          -- The key to press when hitting the accept keybinding but no completion is showing.
          -- Defaults to \t normally or <c-n> when a popup is showing. 
          accept_fallback = nil,
          -- Key bindings for managing completions in virtual text mode.
          key_bindings = {
              -- Accept the current completion.
              accept = "<Tab>",
              -- Accept the next word.
              accept_word = false,
              -- Accept the next line.
              accept_line = false,
              -- Clear the virtual text.
              clear = false,
              next = "<C-Left>",      -- Control + Command + 上箭头
              prev = "<C-Right>",    -- Control + Command + 下箭头
          }
      }
    })

    vim.keymap.set("i", "<C-g>a", require("codeium.virtual_text").complete, {
        silent = true,
        desc = "Codeium: 手动触发 AI 补全",
    })
end

return {
    "Exafunction/codeium.nvim",
    enabled = true,
    dependencies = { "nvim-lua/plenary.nvim" },
    config = M.config,
}
