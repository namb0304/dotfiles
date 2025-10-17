return {
  -- ステータスラインのプラグイン 'lualine' の設定を上書きする
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        -- ウィンドウの境界線を引く文字を指定
        winbar = {
          lualine_c = { { "filename" } },
        },
        winseparator = "│", -- ここで境界線の見た目を設定！
      },
    },
  },
}
