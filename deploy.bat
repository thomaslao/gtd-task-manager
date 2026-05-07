@echo off
echo ========================================
echo   GTD 任務管理系統 - 自動部署腳本
echo ========================================
echo.

cd /d "%~dp0"

echo [1/5] 初始化 Git 倉庫...
git init
echo.

echo [2/5] 添加 GTD 專案檔案...
git add gtd-task-manager.html
git add manifest.json
git add sw.js
git add generate-icons.html
git add icon.svg
git add README.md
git add DEPLOY.md
git add PWA-INSTALL-GUIDE.md
echo.

echo [3/5] 提交檔案...
git commit -m "✨ 初始化 GTD 任務管理系統 PWA 應用"
echo.

echo [4/5] 設置分支為 main...
git branch -M main
echo.

echo [5/5] 準備推送到 GitHub...
echo.
echo ========================================
echo   請完成以下步驟：
echo ========================================
echo.
echo 1. 在 GitHub 創建新倉庫：
echo    打開：https://github.com/new
echo    倉庫名稱：gtd-task-manager
echo    設為 Public（公開）
echo    不要勾選 Add README
echo    點擊 Create repository
echo.
echo 2. 創建完成後，執行以下命令：
echo.
echo    git remote add origin https://github.com/thomaslao/gtd-task-manager.git
echo    git push -u origin main
echo.
echo 3. 在 GitHub 倉庫頁面：
echo    Settings → Pages → Source: main branch → Save
echo.
echo 4. 等待 1-2 分鐘，訪問：
echo    https://thomaslao.github.io/gtd-task-manager/
echo.
echo ========================================
pause
