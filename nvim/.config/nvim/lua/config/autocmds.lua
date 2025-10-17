-- ~/.config/nvim/lua/config/autocmds.lua

-- インサートモードを抜けた時に、自動でファイルを保存する
vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*", -- すべてのファイルを対象
  command = "write", -- :writeコマンドを実行する
})

-- ~/.config/nvim/lua/config/autocmds.lua

-- カラースキームが読み込まれた時に、各種UIの色を上書きする
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local c = require("tokyonight.colors").setup() -- 使っているテーマの色情報を取得

    -- 縦の境界線
    vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#00FF00" })

    -- 横の境界線（= ステータスライン）
    -- アクティブなウィンドウのステータスライン
    vim.api.nvim_set_hl(0, "StatusLine", { fg = "#000000", bg = "#00FF00" })
    -- 非アクティブなウィンドウのステータスライン
    vim.api.nvim_set_hl(0, "StatusLineNC", { fg = c.fg_dark, bg = "#005f00" })
  end,
})
