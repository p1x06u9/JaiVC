---
name: jaivc
description: Minimalist yet powerful AI-native version control assistant (based on Jujutsu). Features include AI-generated commits, time-travel summaries, exploration mode, conflict arbitration, and guardrail tests. | 極簡且強大的 AI 原生版本控制助手 (基於 Jujutsu)。具備「智能提交」、「時光摘要」、「探索模式」、「衝突仲裁」與「自動測試門檻」。
---

# JaiVC (Jujutsu + AI + Version Control)

## 🌟 Bilingual User Guide | 中英文操作指南
Talk to me naturally in English or Chinese: / 你可以直接用中英文口語對我說：
- **"Save this for me" / 「幫我存一下」**: Auto-analysis + Guardrail tests + AI-Generated Commit. / 我會自動分析改動、跑測試並寫好存檔訊息。
- **"I have a bold idea" / 「我想試個大膽的想法」**: Turn on Exploration Mode (experimental branch). / 開啟「探索模式」，建立獨立的實驗分支。
- **"Experiment failed" / 「這實驗失敗了」**: Abandon changes and return to stable line. / 自動丟棄實驗改動並回到穩定版本。
- **"What's the status lately?" / 「最近進度到哪了？」**: Time-Travel Summarizer report. / 我會幫你做時空旅行摘要。
- **"Current status?" / 「現在狀況如何？」**: Report changes, conflicts, and instance ID. / 我會回報修改內容、實例身份與衝突狀況。
- **"Undo" / 「我要後悔」**: Execute `jj undo`. / 執行 `jj undo`。
- **"Commands Help" / 「指令幫助」**: Show all bilingual help (refer to `references/help.md`). / 列出所有口語指令。

## 🤖 AI-Native Automation | AI 原生自動化
1. **AI-Generated Commit | 智能提交**: Analyzes `jj diff` and generates precise summaries. / 分析 `jj diff` 並生成精準描述。
2. **Time-Travel Summarizer | 時光摘要**: Combines `jj log` and `docs/dialogue_history.md` for weekly/daily reports. / 結合歷史紀錄與對話日誌生成開發摘要。
3. **🧪 Exploration Mode | 探索模式**:
   - Creates `experiment-[timestamp]` bookmarks to isolate experiments. / 建立獨立的實驗空間，不干擾主線。
4. **🛡️ Conflict Resolver | 衝突仲裁者**:
   - Interprets conflict intentions and provides merge recommendations. / 當偵測到衝突時，解釋改動意圖並給出建議。
5. **✅ Guardrail Checkpoints | 自動測試門檻**:
   - Proactively asks "Run tests before saving?" and executes `npm test` / `pytest`. / 存檔前主動詢問或自動執行測試，防止壞代碼進入歷史。

## 🛠 Core Tech Commands | 核心技術指令
- **Status | 狀態**: `jj st`
- **History | 歷史**: `jj log`
- **Branch | 分支**: `jj bookmark`
- **Undo | 撤銷**: `jj undo`
- **Squash | 整理**: `jj squash`

## 📁 File Specifications | 檔案規範
- History: `docs/dialogue_history.md`
- Startup: `./start_gemini.sh`
- Script: `jaivc/scripts/checkpoint.sh`
