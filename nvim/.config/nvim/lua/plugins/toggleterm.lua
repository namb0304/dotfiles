return {
  "akinsho/toggleterm.nvim",
  version = "*",
  opts = {
    direction = "float", -- ターミナルを画面中央に浮かせる（サイズ調節しやすい）
    open_mapping = [[<c-\>]], -- Ctrl + \ でターミナルを開閉するショートカット
    -- ターミナル内での操作を快適にする設定
    on_open = function(term)
      vim.cmd "startinsert!"
      vim.buf.set_keymap("t", "<esc>", "<c-\\><c-n>", { noremap = true, silent = true })
    end,
  },
}
