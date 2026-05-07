# 🧠 GTD 任務管理系統 - 第二大腦

> 清空大腦，建立可靠的第二大腦

一個基於 **GTD (Getting Things Done)** 理念的現代化任務管理網頁應用，支援 PWA 離線使用。

![GTD](https://img.shields.io/badge/GTD-Getting%20Things%20Done-success)
![PWA](https://img.shields.io/badge/PWA-Progressive%20Web%20App-blue)
![Offline](https://img.shields.io/badge/Offline-Supported-orange)

## ✨ 功能特色

### 🎯 核心 GTD 流程
- **收集 (Capture)** - 快速捕捉所有想法和任務
- **理清 (Clarify)** - 將模糊資訊轉化為可行動步驟
- **組織 (Organize)** - 智能分類和優先級管理
- **回顧 (Review)** - 定期檢視和整理任務
- **執行 (Engage)** - 專注於下一步行動

### 📋 任務管理
- ✅ 五大分類：收集箱、下一步行動、等待他人、項目、未來/也許
- ✅ 三級優先級：高、中、低
- ✅ 子任務系統（含進度追蹤）
- ✅ 截止時間設定
- ✅ 任務編輯和搜尋
- ✅ 匯入/匯出 JSON

### 📊 數據視覺化
- 📈 分類分佈柱狀圖
- 🎯 優先級分佈圖
- 🔄 完成進度環形圖
- 📉 即時統計卡片

### 🌙 用戶體驗
- 🎨 深色模式支援
- ⌨️ 鍵盤快捷鍵
- 🔍 即時搜尋
- 🔔 截止時間提醒
- 💾 本地持久化
- 📴 PWA 離線使用

## 🚀 快速開始

### 方法 1：直接開啟（最簡單）

直接雙擊 `gtd-task-manager.html` 在瀏覽器中打開即可使用！

### 方法 2：本地伺服器

```bash
cd d:\Dropbox\___teaching\__github\mission
python -m http.server 8080
```

然後訪問：http://localhost:8080/gtd-task-manager.html

### 方法 3：安裝為 PWA 應用

1. 使用本地伺服器或部署到網路
2. 點擊右上角的 📲 安裝按鈕
3. 添加到主畫面，像原生應用一樣使用

詳細部署說明請查看：[DEPLOY.md](DEPLOY.md)

## 📁 專案結構

```
mission/
├── gtd-task-manager.html    # 主應用（單檔案，包含所有功能）
├── manifest.json            # PWA 配置檔案
├── sw.js                    # Service Worker（離線支援）
├── generate-icons.html      # 圖標生成工具
├── icon.svg                 # SVG 格式圖標
├── PWA-INSTALL-GUIDE.md     # PWA 安裝指南
├── DEPLOY.md                # 部署說明
└── README.md                # 本檔案
```

## ⌨️ 鍵盤快捷鍵

| 快捷鍵 | 功能 |
|--------|------|
| `Ctrl + K` | 快速搜尋 |
| `Ctrl + N` | 新增任務 |
| `Ctrl + D` | 切換深色模式 |
| `?` | 顯示快捷鍵提示 |
| `Esc` | 關閉彈出視窗 |

## 📱 PWA 支援

安裝後可以享受：
- 📴 離線使用（不需要網路）
- ⚡ 快速載入
- 🔔 推送通知
- 📲 像原生應用一樣

詳細安裝說明：[PWA-INSTALL-GUIDE.md](PWA-INSTALL-GUIDE.md)

## 🛠️ 技術棧

- **前端**：純 HTML + CSS + JavaScript（無外部依賴）
- **儲存**：LocalStorage
- **PWA**：Service Worker + Manifest
- **離線**：快取機制

## 💡 使用技巧

### GTD 最佳實踐

1. **每日清空收集箱** - 將所有想法分類整理
2. **兩分鐘法則** - 能在兩分鐘完成的立即執行
3. **每週回顧** - 定期檢視和重新排序
4. **專注下一步** - 工作時只看「下一步行動」清單
5. **靈活調整** - 根據精力和時間調整任務

### 高效使用

- 善用搜尋功能快速找到任務
- 使用子任務分解複雜項目
- 設置截止時間和提醒
- 定期匯出備份數據
- 利用統計圖表追蹤進度

## 📊 螢幕截圖

### 主介面
- 快速收集任務
- 五大分類管理
- 即時統計卡片

### 統計圖表
- 分類分佈視覺化
- 優先級一目了然
- 完成進度追蹤

### 深色模式
- 護眼設計
- 夜間友好
- 自動保存偏好

## 🤝 貢獻

歡迎提出建議和問題！

## 📄 授權

MIT License

## 🌟 靈感來源

本專案基於 David Allen 的 **Getting Things Done (GTD)** 方法論設計，結合「第二大腦」理念，幫助你：

- 🧠 清空大腦，減少焦慮
- 📋 建立可靠的外部系統
- 🎯 專注於真正重要的事
- ⚡ 提高生產力和效率

---

**開始使用你的第二大腦系統吧！** 🚀

> "大腦是用來產生想法，而不是用來儲存想法的。" - David Allen
