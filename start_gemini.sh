#!/bin/bash
# start_gemini.sh - 簡易啟動腳本

echo "請輸入這個實例的名字 (例如: Jerry, Assistant, Expert):"
read INSTANCE_NAME

if [ -z "$INSTANCE_NAME" ]; then
    INSTANCE_NAME="Agent-$(date +%s | tail -c 4)"
fi

echo "🚀 正在為 [$INSTANCE_NAME] 準備環境..."

# 1. 確保 jj 已經初始化 (如果還沒的話)
if [ ! -d ".jj" ]; then
    echo "初始化版本控制系統..."
    jj --no-pager git init 2>/dev/null
fi

# 2. 為這個實例建立獨立的工作分支 (Bookmark)
jj --no-pager bookmark create "chat-$INSTANCE_NAME" 2>/dev/null
jj --no-pager bookmark set "chat-$INSTANCE_NAME" -r @ 2>/dev/null

echo "------------------------------------------------"
echo "✅ 準備就緒！我是 [$INSTANCE_NAME]"
echo "提示：我會自動在所有修改前加上 [$INSTANCE_NAME] 標籤。"
echo "------------------------------------------------"

# 啟動 Gemini CLI 並告訴它自己的名字
# 注意：這裡假設你使用的啟動指令是 gemini (請根據實際情況調整)
export GEMINI_INSTANCE_ID="$INSTANCE_NAME"
gemini
