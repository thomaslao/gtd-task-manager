@echo off
chcp 65001 >nul
echo.
echo ════════════════════════════════════════════
echo   🚀 GTD 任務管理系統 - 一鍵部署工具
echo ════════════════════════════════════════════
echo.

cd /d "%~dp0"

echo 📋 部署前準備：
echo.
echo 請先在瀏覽器完成以下步驟：
echo.
echo 1️⃣  打開：https://github.com/new
echo.
echo 2️⃣  填寫：
echo    • Repository name: gtd-task-manager
echo    • 選擇：Public（公開）
echo    • 不要勾選任何選項
echo.
echo 3️⃣  點擊：Create repository
echo.
echo ────────────────────────────────────────────
echo.

set /p CONFIRM="✅ 已完成上述步驟？(y/n): "

if /i "%CONFIRM%" neq "y" (
    echo.
    echo ⚠️  請先創建 GitHub 倉庫，然後再運行此腳本
    echo.
    pause
    exit /b
)

echo.
echo ════════════════════════════════════════════
echo   開始部署...
echo ════════════════════════════════════════════
echo.

echo [1/4] 設置遠端倉庫...
git remote set-url origin https://github.com/thomaslao/gtd-task-manager.git 2>nul
if errorlevel 1 (
    git remote add origin https://github.com/thomaslao/gtd-task-manager.git
)
echo ✅ 完成
echo.

echo [2/4] 推送代碼到 GitHub...
git push -u origin main
if errorlevel 1 (
    echo.
    echo ❌ 推送失敗！可能原因：
    echo    • 倉庫還未創建
    echo    • 名稱不是 gtd-task-manager
    echo    • 需要瀏覽器登入 GitHub
    echo.
    echo 請檢查後重試，或改用 Netlify Drop：
    echo https://app.netlify.com/drop
    echo.
    pause
    exit /b
)
echo ✅ 完成
echo.

echo [3/4] 啟用 GitHub Pages...
echo.
echo ⚠️  請手動操作：
echo    1. 打開：https://github.com/thomaslao/gtd-task-manager/settings/pages
echo    2. Source 選擇：Deploy from a branch
echo    3. Branch 選擇：main / (root)
echo    4. 點擊 Save
echo.
pause

echo.
echo [4/4] 完成！
echo.
echo ════════════════════════════════════════════
echo   🎉 部署成功！
echo ════════════════════════════════════════════
echo.
echo 等待 1-2 分鐘後，訪問：
echo https://thomaslao.github.io/gtd-task-manager/
echo.
echo 在手機上安裝：
echo • iPhone: Safari 打開 → 分享 → 添加到主畫面
echo • Android: Chrome 打開 → 選單 → 安裝應用
echo.
echo ════════════════════════════════════════════
echo.
pause
