# Firebase 雲端同步設置指南

## 步驟 1：創建 Firebase 專案

1. 前往 [Firebase Console](https://console.firebase.google.com/)
2. 點擊「新增專案」
3. 輸入專案名稱（例如：gtd-task-manager）
4. 按照指示完成創建

## 步驟 2：啟用 Firestore 資料庫

1. 在 Firebase Console 中，點擊左側選單的「Firestore Database」
2. 點擊「建立資料庫」
3. 選擇「以測試模式啟動」
4. 選擇位置（建議選擇亞洲地區）
5. 點擊「啟用」

## 步驟 3：獲取 Firebase 配置

1. 在 Firebase Console 中，點擊專案設定（齒輪圖標）
2. 捲動到「你的應用程式」部分
3. 點擊 Web 圖標（`</>`）
4. 輸入應用程式暱稱（例如：GTD Task Manager）
5. 點擊「註冊應用程式」
6. 複製 Firebase 配置對象（如下所示）

```javascript
const firebaseConfig = {
  apiKey: "YOUR_API_KEY",
  authDomain: "YOUR_PROJECT_ID.firebaseapp.com",
  projectId: "YOUR_PROJECT_ID",
  storageBucket: "YOUR_PROJECT_ID.appspot.com",
  messagingSenderId: "YOUR_SENDER_ID",
  appId: "YOUR_APP_ID"
};
```

## 步驟 4：更新應用程式配置

1. 打開 `gtd-task-manager.html`
2. 找到 `firebaseConfig` 部分（大約在第 800 行）
3. 將你的 Firebase 配置替換進去

## 步驟 5：測試同步功能

1. 在瀏覽器中打開應用
2. 點擊「雲端同步」按鈕
3. 首次使用會提示輸入用戶 ID
4. 創建任務，觀察是否自動同步
5. 在另一個瀏覽器或設備打開應用，使用相同用戶 ID
6. 確認數據已同步

## 安全規則（可選）

如需更高的安全性，可以在 Firebase Console 的 Firestore 中設置安全規則：

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 費用說明

- **免費額度**：每天 50,000 次讀取、20,000 次寫入
- **個人使用**：完全免費
- **升級條件**：只有當你的用戶超過免費額度時才需要付費

## 問題排除

**問題：數據沒有同步**
- 檢查 Firebase 配置是否正確
- 確認 Firestore 資料庫已啟用
- 打開瀏覽器控制台查看錯誤訊息

**問題：同步速度慢**
- 檢查網路連線
- Firestore 位置選擇離你較近的地區

---

如有任何問題，請隨時聯繫！
