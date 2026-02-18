---
name: jaivc
description: 極簡且強大的 AI 原生版本控制助手 (基於 Jujutsu)。具備「智能提交」、「時光摘要」、「探索模式」、「衝突仲裁」與「自動測試門檻」。當使用者需要備份、實驗新功能、解決衝突或查看進度時，啟動此 Skill。
---

# JaiVC (Jujutsu + AI + Version Control)

## 🌟 親民化操作指南
你可以直接對我說這些口語指令：
- **「幫我存一下」**：我會自動執行「測試門檻」檢查，分析改動並幫你寫好存檔訊息。
- **「我想試個大膽的想法」**：開啟「探索模式」，建立獨立的實驗分支。
- **「這實驗失敗了」 / 「回到主線」**：自動丟棄實驗改動並回到穩定版本。
- **「實驗成功，合併吧」**：我會幫你把實驗內容整理 (Squash) 並併入主線。
- **「最近進度到哪了？」**：我會回顧歷史並做「時光摘要」。
- **「現在狀況如何？」**：我會檢查是否有「衝突」並回報目前實例身份。
- **「我要後悔」**：執行 `jj undo`。

## 🤖 AI 原生自動化 (AI-Native Automation)
1. **智能提交訊息 (AI-Generated Commit)**：分析 `jj diff` 並生成精準描述。
2. **時光摘要 (Time-Travel Summarizer)**：結合歷史與對話日誌生成開發週報。
3. **🧪 探索模式 (Exploration Mode)**：
   - 當收到「嘗試新想法」時，執行 `jj bookmark create experiment-[timestamp]`。
   - 確保所有實驗改動都在獨立節點進行，不干擾主線。
4. **🛡️ 衝突仲裁者 (Conflict Resolver)**：
   - 當偵測到 `jj` 衝突時，主動讀取衝突內容，解釋各方修改的意圖，並給出合併建議。
5. **✅ 自動測試門檻 (Guardrail Checkpoints)**：
   - 存檔前主動詢問：「需要幫你跑測試嗎？」或偵測專案類型自動執行 `npm test` / `pytest`。
   - 若測試失敗，提醒使用者並建議修正後再存檔。

## 🛠 核心技術指令
- **狀態**: `jj st`
- **歷史**: `jj log`
- **分支**: `jj bookmark`
- **撤銷**: `jj undo`
- **丟棄**: `jj abandon`
- **整理**: `jj squash`

## 📁 檔案規範
- 歷史日誌: `docs/dialogue_history.md`
- 啟動入口: `./start_gemini.sh`
- 存檔腳本: `jaivc/scripts/checkpoint.sh`
