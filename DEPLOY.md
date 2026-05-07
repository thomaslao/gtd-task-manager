# 🚀 GTD 任務管理系統 - 部署指南

## 📱 部署到 GitHub Pages（推薦）

### 步驟 1：建立 GitHub 倉庫

1. 前往 https://github.com/new
2. 倉庫名稱：`gtd-task-manager`
3. 設為 **Public**（公開）
4. 點擊「Create repository」

### 步驟 2：上傳檔案

在終端機執行：

```bash
cd d:\Dropbox\___teaching\__github\mission

# 初始化 Git（如果還沒有）
git init

# 添加 GTD 相關檔案
git add gtd-task-manager.html
git add manifest.json
git add sw.js
git add generate-icons.html
git add icon.svg
git add PWA-INSTALL-GUIDE.md
git add README.md

# 提交
git commit -m "✨ 建立 GTD 任務管理系統 PWA 應用"

# 添加 GitHub 遠端倉庫（替換為你的倉庫 URL）
git remote add origin https://github.com/你的用戶名/gtd-task-manager.git

# 推送
git branch -M main
git push -u origin main
```

### 步驟 3：啟用 GitHub Pages

1. 進入你的 GitHub 倉庫
2. 點擊 **Settings** → **Pages**
3. Source 選擇 **Deploy from a branch**
4. Branch 選擇 **main**，資料夾選擇 **/(root)**
5. 點擊 **Save**

等待 1-2 分鐘，你的應用就會在：
```
https://你的用戶名.github.io/gtd-task-manager/
```

---

## 🌐 其他部署選項

### 選項 1：Netlify（超簡單）

1. 前往 https://app.netlify.com/drop
2. 將以下檔案拖曳到頁面：
   - `gtd-task-manager.html`
   - `manifest.json`
   - `sw.js`
   - `generate-icons.html`
   - `icon.svg`
3. 完成！立即獲得網址

### 選項 2：Vercel

1. 安裝 Vercel CLI：
   ```bash
   npm i -g vercel
   ```

2. 部署：
   ```bash
   cd d:\Dropbox\___teaching\__github\mission
   vercel
   ```

3. 按照提示完成部署

### 選項 3：GitHub Pages（使用 GitHub Desktop）

1. 下載 GitHub Desktop：https://desktop.github.com/
2. 建立新倉庫，選擇 mission 資料夾
3. Commit 並 Push
4. 在 GitHub 網站啟用 Pages

---

## 📲 在手機上安裝

部署完成後：

### iPhone/iPad (Safari)
1. 用 Safari 打開你的網址
2. 點擊分享按鈕（⬆️）
3. 選擇「添加到主畫面」
4. 點擊「添加」

### Android (Chrome)
1. 用 Chrome 打開你的網址
2. 點擊選單（⋮）
3. 選擇「安裝應用」或「添加到主畫面」
4. 點擊「安裝」

### 電腦 (Chrome/Edge)
1. 打開網址
2. 點擊地址欄右側的安裝圖標（📥）
3. 點擊「安裝」

---

## 🔧 本地開發測試

使用 Python 啟動本地伺服器：

```bash
cd d:\Dropbox\___teaching\__github\mission
python -m http.server 8080
```

然後訪問：http://localhost:8080/gtd-task-manager.html

或使用 VS Code Live Server 插件

---

## 📊 檔案清單

部署時需要包含的檔案：

- ✅ `gtd-task-manager.html` - 主應用
- ✅ `manifest.json` - PWA 配置
- ✅ `sw.js` - Service Worker
- ✅ `generate-icons.html` - 圖標生成器
- ✅ `icon.svg` - SVG 圖標
- ✅ `PWA-INSTALL-GUIDE.md` - 安裝指南
- ✅ `README.md` - 本檔案

---

## 💡 提示

1. **HTTPS 是必須的**：PWA 需要 HTTPS 才能安裝（localhost 除外）
2. **GitHub Pages 自動提供 HTTPS**
3. **更新應用**：推送新代碼後，用戶重新整理即可
4. **自訂網域**：可以在 GitHub Pages 設定自訂網域

---

**部署完成後，你就可以在手機上隨時使用 GTD 系統了！** 🎉
