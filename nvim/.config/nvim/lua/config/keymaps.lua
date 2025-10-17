-- ~/.config/nvim/lua/config/keymaps.lua

-- 現在のファイルを実行した後、インタラクティブなターミナルを維持する
vim.keymap.set("n", "<leader>r", function()
  local filetype = vim.bo.filetype
  -- ファイル名にスペースなどがあっても安全に扱えるようにする
  local filepath = vim.fn.shellescape(vim.fn.expand("%"))
  -- あなたが使っているターミナルの種類を自動で取得する (zsh, bashなど)
  local shell = os.getenv("SHELL")

  local function run_in_terminal(command)
    -- 例: "python3 test.py; exec zsh" という命令文を組み立てる
    local cmd_string = string.format("%s %s; exec %s", command, filepath, shell)
    vim.cmd(string.format("split | terminal %s -c '%s'", shell, cmd_string))
  end

  if filetype == "python" then
    run_in_terminal("python3")
  elseif filetype == "javascript" then
    run_in_terminal("node")
  elseif filetype == "typescript" then
    run_in_terminal("ts-node")
  elseif filetype == "php" then
    run_in_terminal("php")
  else
    vim.notify(
      "このファイルタイプに対応する実行コマンドがありません: " .. filetype,
      vim.log.levels.WARN
    )
  end
end, { desc = "Run file and keep terminal" })

-- keymaps.luaの末尾に追記

-- ターミナル操作のショートカット
local Terminal = require("toggleterm.terminal").Terminal
-- 横に新しいターミナルタブを作成する関数
local function new_horizontal_term()
  local term = Terminal:new { direction = "horizontal" }
  return term:toggle()
end

-- ターミナルを開いた状態で Ctrl + t を押すと、横に新しいタブができる
vim.keymap.set("t", "<C-t>", new_horizontal_term, { desc = "New horizontal terminal" })
