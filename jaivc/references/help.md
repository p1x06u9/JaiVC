# 💡 JaiVC Help | 智慧助手幫助手冊

You can talk to me naturally to manage your development.
你可以用最自然的方式叫我幫你管理開發過程：

### 📥 Smart Save | 智能儲存與備份
- **"Save this for me" | 「幫我存一下」**: I'll run tests and generate an AI commit message. / 我會自動執行「測試檢查」並幫你寫好 AI 存檔訊息。
- **"Save: [msg]" | 「紀錄進度：[說明]」**: Manual commit with your specific message. / 手動指定訊息進行存檔。
- **"What's the status lately?" | 「最近進度到哪了？」**: I'll provide a time-travel summary of recent changes. / 我會回報最近的開發摘要與進度報告。

### 🧪 Exploration Mode | 探索模式 (實驗功能)
- **"I have a bold idea" | 「我想試個大膽的想法」**: I'll open an `experiment-xxxx` isolated branch for you. / 我會為你開啟一個獨立的實驗空間。
- **"Experiment failed" | 「這實驗失敗了」**: I'll discard changes and go back to the stable state. / 我會幫你丟棄這個想法並回到穩定狀態 (jj abandon)。
- **"Experiment succeeded" | 「實驗成功，合併吧」**: I'll squash your experiment into the main line. / 我會幫你整理實驗內容並併入主線 (jj squash)。

### ⏪ Rescue & Undo | 撤銷與救援
- **"Undo" | 「我要後悔 / 回到上一步」**: Revert the last operation (jj undo). / 撤銷剛才的動作 (jj undo)。
- **"Discard this version" | 「這版不要了」**: Abandon the current changes. / 丟棄目前的修改。

### 🛡️ Conflict & Checks | 衝突與檢查
- **"Is there a conflict?" | 「有沒有人跟我改到同一個地方？」**: Check for multi-instance conflicts. / 自動偵測衝突。
- **"Current status?" | 「現在狀況如何？」**: List changes, conflicts, and your Instance ID. / 列出目前的修改、衝突狀況與你的實例 ID。
- **"Help me resolve conflicts" | 「幫我解決衝突」**: I'll analyze intentions and offer merge advice. / 我會分析衝突原因並給你合併建議 (Conflict Arbiter)。

### ✅ Tests | 測試檢查
- **"Run some tests" | 「幫我跑個測試」**: Detect project type and run tests (npm test / pytest). / 我會偵測專案類型並執行測試。

---
**Tips**: Run `./start_gemini.sh` before starting Gemini to activate JaiVC!
**提示**：開啟 Gemini 前，請先跑 `./start_gemini.sh` 來啟動 JaiVC 環境！
