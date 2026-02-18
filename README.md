# 🤖 Gemini Skill: JaiVC (Jujutsu + AI + Version Control)

> **「幫我存一下！」 / "Save this for me!"**  
> —— Making version control as simple as chatting, managed entirely by AI.  
> —— 讓版本控制變得像聊天一樣簡單，由 AI 為你打理一切。

`JaiVC` is an **AI-native version control assistant** specifically designed for the Gemini CLI. By integrating modern **Jujutsu (jj)** technology with Gemini's reasoning capabilities, it automates commit messages, summarizes development progress, manages experimental branches, and provides intelligent conflict resolution for seamless collaboration.

`JaiVC` 是專為 Gemini CLI 設計的 **AI 原生版本控制助手**。它結合了現代化的 **Jujutsu (jj)** 技術與 Gemini 的理解能力，不僅能自動為你寫存檔訊息 (Commit Message)，還能幫你總結開發進度、開啟實驗分支，並在多人協作發生衝突時提供智能建議。

---

## 🌟 核心特色 | Key Features

- **🗣️ Natural Language Ops | 全口語操作**: Forget technical commands. Just say "Save this" or "Undo that". / 忘記技術指令。只要說「幫我存一下」或「我要後悔」。
- **🤖 AI Commit | 智能提交**: AI analyzes your code changes and generates precise commit messages automatically. / AI 自動分析代碼異動，並生成精準的存檔描述。
- **🧪 Exploration Mode | 探索模式**: Say "I have a bold idea," and AI will spin up an experimental branch. / 說「我想試個大膽的想法」，AI 自動開闢實驗分支。
- **🛡️ Conflict Arbiter | 衝突仲裁者**: AI interprets conflicting intentions and suggests the best merge strategy. / 多人撞車時，AI 解讀各方改動意圖，建議最佳合併方案。
- **📜 Summarizer | 時光摘要**: Get a concise progress briefing by asking "What's the status lately?". / 問一聲「最近進度到哪了？」，AI 為你做精簡的進度簡報。
- **✅ Guardrail | 測試門檻**: Automatically checks tests (npm test / pytest) before saving to ensure code health. / 建立存檔前自動檢查測試，確保紀錄裡的每一行 Code 都是健康的。

---

## 🛠️ 安裝引擎 | Prerequisites (Jujutsu)

JaiVC requires the `jj` engine to operate. / JaiVC 需要底層引擎 `jj` 才能運作。

### **macOS**
```bash
brew install jj
```

### **Windows**
```bash
# Using Scoop
scoop install jj
```

### **Linux**
```bash
cargo install jj-cli
```

---

## 📥 安裝教學 | Installation

1. **Download the file | 下載檔案**: 
   Download `jaivc.skill` to your project folder. / 下載本倉庫中的 `jaivc.skill` 到專案資料夾。

2. **Add to Gemini CLI | 載入至 Gemini**:
   In Gemini CLI, type: / 在 Gemini 對話視窗輸入：
   ```text
   /skill add jaivc.skill
   ```

---

## 🚀 快速開始 | Quick Start

1. **Set Permissions | 設定權限**:
   ```bash
   chmod +x start_gemini.sh
   ```

2. **Launch Environment | 啟動環境**:
   ```bash
   ./start_gemini.sh
   ```
   Follow the prompt to enter your name (e.g., `Jerry`). / 跟隨提示輸入名字。

---

## 💡 常用口語指令 | Common Commands

| User Request | 使用者口語 | AI Action |
| :--- | :--- | :--- |
| **"Save this"** | **「幫我存一下」** | Auto-analysis + Test + Commit / 自動分析+跑測試+存檔 |
| **"Save: [msg]"** | **「紀錄進度：[說明]」** | Manual commit with message / 手動指定訊息存檔 |
| **"Recent progress?"** | **「最近進度到哪了？」** | Progress summary & Briefing / 生成開發摘要與進度報告 |
| **"I have an idea"** | **「我想試個大膽的想法」** | Create experiment-xxxx branch / 自動開啟實驗分支 |
| **"Fix conflicts"** | **「幫我解決衝突」** | AI analysis & merge advice / 分析衝突並提供合併建議 |
| **"Undo"** | **「我要後悔 / 回到上一步」** | Revert last operation / 撤銷上一個動作 (Undo) |
| **"Status?"** | **「現在狀況如何？」** | Check files, ID, and conflicts / 查看檔案、身份與衝突 |

---

## 📄 授權條款 | License

This project is licensed under the **MIT License**. / 本專案採用 MIT 授權。
