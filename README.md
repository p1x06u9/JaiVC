# 🤖 Gemini Skill: jaivc (Jujutsu Version Control)

> **「幫我存一下！」** —— 讓版本控制變得像聊天一樣簡單。

`jaivc` 是一個專為 Gemini CLI 設計的高級版本控制 Skill。它基於現代化的 **Jujutsu (jj)** 版本控制系統，不僅能管理程式碼，還能追蹤你的對話歷史、設計決策，並完美支援多個 Gemini 實例同時協作。

---

## 🌟 核心特色

- **🗣️ 口語化指令**：不需要記住 `git commit` 或 `jj desc`。只要說「幫我存一下」或「我要後悔」，Gemini 就會自動處理。
- **👥 多實例協作**：專為多個 Gemini CLI 同時操作設計。自動識別實例 ID，確保每個人的修改都有清晰的標籤（例如：`[Agent-A]`）。
- **⏳ 最強後悔藥**：基於 Jujutsu 的 `undo` 功能，你可以隨時撤銷任何操作，甚至是撤銷「撤銷」。
- **📝 對話存檔 (DVC)**：自動將重要的決策與討論摘要記錄在 `docs/dialogue_history.md`，讓開發歷程有跡可循。
- **🛡️ 智能衝突預防**：自動偵測多人間的修改衝突，並在第一時間提醒使用者。

---

## 🛠️ 前置需求

在使用此 Skill 之前，你的電腦需要安裝 **Jujutsu (jj)**：

- **macOS**: `brew install jj`
- **Linux**: `cargo install jj-cli` 或下載 [預編譯 Binary](https://github.com/martinvonz/jj/releases)
- **Windows**: `scoop install jj`

---

## 📥 安裝教學

1. **下載 Skill 檔案**：
   下載本倉庫中的 `jaivc.skill`。

2. **載入至 Gemini CLI**：
   在 Gemini 對話視窗中輸入：
   ```text
   /skill add path/to/jaivc.skill
   ```

---

## 🚀 快速開始 (親民版)

為了讓多實例管理更簡單，我們提供了一個「一鍵啟動」腳本：

1. **賦予權限** (僅需一次)：
   ```bash
   chmod +x start_gemini.sh
   ```

2. **啟動 Gemini**：
   ```bash
   ./start_gemini.sh
   ```
   腳本會詢問你的名字（例如：`小明`），之後 Gemini 做出的所有紀錄都會標註為 `[小明]`。

---

## 💡 常用口語指令

你可以隨時對 Gemini 說：

| 使用者口語 | 對應動作 |
| :--- | :--- |
| **「幫我存一下」** | 建立版本紀錄點 (Checkpoint) |
| **「紀錄進度：[說明]」** | 建立帶有特定訊息的存檔 |
| **「我要後悔」 / 「回到上一步」** | 撤銷上一個動作 (Undo) |
| **「現在狀況如何？」** | 查看目前修改了哪些檔案與實例身份 |
| **「看看之前的紀錄」** | 列出開發歷史 (Log) |
| **「查查以前的決定」** | 讀取對話日誌檔案 |

---

## 📂 專案結構

- `jaivc/`: Skill 原始碼。
- `jaivc.skill`: 已打包的發佈檔。
- `start_gemini.sh`: 親民版啟動腳本。
- `docs/dialogue_history.md`: (自動生成) 對話與決策紀錄。
- `.jj/`: (自動生成) Jujutsu 版本庫資料夾。

---

## 📄 授權條款

本專案採用 [MIT License](LICENSE) 授權。
