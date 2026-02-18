# 🤖 Gemini Skill: JaiVC (Jujutsu + AI + Version Control)

> **「幫我存一下！」** —— 讓版本控制變得像聊天一樣簡單，由 AI 為你打理一切。

`JaiVC` 是專為 Gemini CLI 設計的 **AI 原生版本控制助手**。它結合了現代化的 **Jujutsu (jj)** 技術與 Gemini 的理解能力，不僅能自動為你寫存檔訊息 (Commit Message)，還能幫你總結開發進度、開啟實驗分支，並在多人協作發生衝突時提供智能建議。

---

## 🌟 核心特色 (AI-Native Features)

- **🗣️ 全口語操作**：忘記 `git commit` 或 `jj desc`。只要說「幫我存一下」或「我要後悔」，AI 就會自動處理技術細節。
- **🤖 智能提交 (AI Commit)**：當你說「存一下」時，AI 會自動分析你的代碼異動，並生成精準的存檔描述。
- **🧪 探索模式 (Exploration)**：說「我想試個大膽的想法」，AI 會自動開闢實驗分支。失敗了一鍵丟棄，成功了一鍵合併。
- **🛡️ 衝突仲裁者 (Conflict Arbiter)**：多人撞車時，AI 會解讀各方改動意圖，並建議最佳合併方案。
- **📜 時光摘要 (Summarizer)**：問一聲「最近進度到哪了？」，AI 會回顧紀錄，為你做一份精簡的進度簡報。
- **✅ 測試門檻 (Guardrail)**：建立存檔前自動檢查測試 (npm test / pytest)，確保紀錄裡的每一行 Code 都是健康的。

---

## 🛠️ 第一步：安裝引擎 (Jujutsu)

JaiVC 需要底層引擎 `jj` 才能運作。請根據你的電腦系統執行對應指令：

### **macOS (蘋果電腦)**
如果你有安裝 [Homebrew](https://brew.sh/)，請打開終端機輸入：
```bash
brew install jj
```

### **Windows (微軟電腦)**
如果你有安裝 [Scoop](https://scoop.sh/)，請執行：
```bash
scoop install jj
```
或者從 [GitHub Releases](https://github.com/martinvonz/jj/releases) 下載 `.exe` 檔案。

### **Linux**
如果你有安裝 Rust 環境，請執行：
```bash
cargo install jj-cli
```

---

## 📥 第二步：下載與安裝 JaiVC

1. **下載檔案**：
   在 GitHub 此頁面下載 `jaivc.skill` 檔案到你的專案資料夾。

2. **載入至 Gemini CLI**：
   打開你的 Gemini CLI 對話視窗，輸入以下指令並按 Enter：
   ```text
   /skill add jaivc.skill
   ```
   *(如果檔案不在當前目錄，請提供完整路徑，例如 `/Users/jerry/downloads/jaivc.skill`)*

---

## 🚀 第三步：啟動你的專屬環境 (推薦方式)

為了讓 JaiVC 知道「你是誰」（方便在多人協作時標註修改者），我們準備了一個簡單的啟動腳本。

1. **設定權限** (只需在第一次使用時執行)：
   在終端機輸入：
   ```bash
   chmod +x start_gemini.sh
   ```

2. **啟動環境**：
   每次要開始工作前，執行：
   ```bash
   ./start_gemini.sh
   ```
   此時腳本會問：「請輸入這個實例的名字 (例如: Jerry, Assistant):」。
   輸入你的名字後，Gemini 就會啟動，並在所有的版本紀錄中標記你的身份。

---

## 💡 第四步：如何跟 JaiVC 溝通？

你可以直接對 Gemini 說這些話，它就會自動執行版本控制：

| 你想做什麼？ | 怎麼對 Gemini 說？ | AI 會幫你做什麼？ |
| :--- | :--- | :--- |
| **保存進度** | 「幫我存一下」 | 自動分析 Code、跑測試並寫好描述存檔 |
| **手動存檔** | 「紀錄進度：完成登入功能」 | 以你指定的文字作為描述存檔 |
| **嘗試實驗** | 「我想試個大膽的想法」 | 自動建立 `experiment-xxxx` 獨立實驗分支 |
| **結束實驗** | 「實驗失敗了」或「實驗成功，合併吧」 | 自動清理實驗內容或整理後併入主線 |
| **後悔復原** | 「我要後悔」或「回到上一步」 | 撤銷剛才的操作 (最強後悔藥) |
| **查看現況** | 「現在狀況如何？」 | 查看改了什麼檔案、目前身份與是否有衝突 |
| **查看進度** | 「最近進度到哪了？」 | 生成最近幾次的開發摘要與對話紀錄總結 |
| **處理衝突** | 「幫我解決衝突」 | 分析多人修改內容並提供專業合併建議 |

---

## 📂 檔案結構說明

- `jaivc/`: JaiVC 的大腦與核心指令。
- `jaivc.skill`: 封裝好的 Skill 檔案，方便散佈與安裝。
- `start_gemini.sh`: 親民的啟動捷徑，自動處理 ID 識別。
- `docs/dialogue_history.md`: (自動生成) 你的重要決策與對話歷史。
- `LICENSE`: 本專案採用 MIT 開源授權，歡迎分享與修改。

---

## 📄 授權條款

本專案採用 **MIT License** 授權。
