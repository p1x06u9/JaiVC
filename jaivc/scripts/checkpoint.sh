#!/bin/bash
# jaivc/scripts/checkpoint.sh - 智能存檔腳本

MESSAGE=$1
SUMMARY=$2
INSTANCE_ID=$3

# 如果沒有傳入訊息，嘗試從環境變數讀取 AI 生成的描述
if [ -z "$MESSAGE" ] && [ ! -z "$AI_GENERATED_DESC" ]; then
    MESSAGE="$AI_GENERATED_DESC"
fi

if [ -z "$MESSAGE" ]; then
    echo "錯誤：請提供存檔訊息，或讓 AI 生成描述。"
    echo "用法: $0 \"訊息內容\" \"[對話摘要]\" \"[實例ID]\""
    exit 1
fi

# 自動加入實例前綴
if [ ! -z "$INSTANCE_ID" ]; then
    MESSAGE="[$INSTANCE_ID] $MESSAGE"
fi

# 確保 docs 目錄存在
mkdir -p docs

# 紀錄對話歷史
if [ ! -z "$SUMMARY" ]; then
    echo -e "\n## $(date) - $INSTANCE_ID\n$SUMMARY" >> docs/dialogue_history.md
fi

# 執行 jj 存檔與開新節點
jj --no-pager desc -m "$MESSAGE"
jj --no-pager new -m "Next task"

echo "✅ JaiVC 存檔成功: $MESSAGE"
