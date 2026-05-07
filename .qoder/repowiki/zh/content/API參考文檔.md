# API參考文檔

<cite>
**本文引用的文件**
- [gtd-task-manager.html](file://gtd-task-manager.html)
</cite>

## 目錄
1. [簡介](#簡介)
2. [項目結構](#項目結構)
3. [核心組件](#核心組件)
4. [架構概覽](#架構概覽)
5. [詳細組件分析](#詳細組件分析)
6. [依賴關係分析](#依賴關係分析)
7. [性能考量](#性能考量)
8. [故障排除指南](#故障排除指南)
9. [結論](#結論)
10. [附錄](#附錄)

## 簡介
本文件為GTD任務管理系統的API參考文檔，涵蓋所有公共JavaScript方法的接口規範、事件接口定義、數據格式定義、localStorage接口使用方法、Blob API使用說明，以及方法調用示例和錯誤處理指南。該系統採用純JavaScript實現，無需外部依賴，所有功能均在單一HTML文件中完成。

## 項目結構
GTD任務管理系統採用單文件架構，包含HTML結構、CSS樣式和JavaScript邏輯，所有功能集中在一個HTML文件中：

```mermaid
graph TB
subgraph "GTD任務管理系統"
HTML[HTML文件]
CSS[內嵌CSS樣式]
JS[JavaScript邏輯]
HTML --> CSS
HTML --> JS
subgraph "核心功能模組"
TaskManagement[任務管理]
UIComponents[UI組件]
DataStorage[數據存儲]
EventHandling[事件處理]
end
JS --> TaskManagement
JS --> UIComponents
JS --> DataStorage
JS --> EventHandling
end
```

**圖表來源**
- [gtd-task-manager.html:852-1469](file://gtd-task-manager.html#L852-L1469)

**節來源**
- [gtd-task-manager.html:1-1469](file://gtd-task-manager.html#L1-L1469)

## 核心組件
系統包含以下核心組件：

### 任務管理組件
- 任務數據模型管理
- 任務狀態切換
- 任務操作（新增、編輯、刪除）
- 子任務管理

### UI組件
- 標籤切換界面
- 表單組件
- 搜尋功能
- 圖表展示

### 數據存儲組件
- localStorage接口封裝
- 任務持久化
- 主題偏好存儲

### 事件處理組件
- DOM事件監聽
- 鍵盤快捷鍵
- 自定義事件

**節來源**
- [gtd-task-manager.html:852-1469](file://gtd-task-manager.html#L852-L1469)

## 架構概覽
系統採用模組化設計，各功能組件相互獨立又協同工作：

```mermaid
graph TD
subgraph "應用層"
UI[用戶界面]
Events[事件處理]
end
subgraph "業務邏輯層"
TaskOps[任務操作]
StatsCalc[統計計算]
ChartRender[圖表渲染]
end
subgraph "數據層"
LocalStorage[localStorage]
MemoryStore[內存存儲]
end
UI --> Events
Events --> TaskOps
TaskOps --> StatsCalc
StatsCalc --> ChartRender
TaskOps --> MemoryStore
MemoryStore --> LocalStorage
LocalStorage --> MemoryStore
```

**圖表來源**
- [gtd-task-manager.html:852-1469](file://gtd-task-manager.html#L852-L1469)

## 詳細組件分析

### 任務管理API

#### setupTabs() 方法
設置標籤切換功能，實現任務分類瀏覽。

**接口規範**
- 名稱: setupTabs()
- 參數: 無
- 返回值: 無
- 作用: 初始化標籤切換事件監聽器

**使用方式**
```javascript
// 在頁面加載完成後自動調用
document.addEventListener('DOMContentLoaded', () => {
    setupTabs();
});
```

**節來源**
- [gtd-task-manager.html:874-884](file://gtd-task-manager.html#L874-L884)

#### setupForm() 方法
設置任務表單提交功能。

**接口規範**
- 名稱: setupForm()
- 參數: 無
- 返回值: 無
- 作用: 監聽任務表單提交事件

**使用方式**
```javascript
// 在頁面加載完成後自動調用
document.addEventListener('DOMContentLoaded', () => {
    setupForm();
});
```

**節來源**
- [gtd-task-manager.html:887-913](file://gtd-task-manager.html#L887-L913)

#### renderTasks() 方法
渲染任務列表，支持過濾和搜尋功能。

**接口規範**
- 名稱: renderTasks()
- 參數: 無
- 返回值: 無
- 作用: 根據當前篩選條件渲染任務列表

**處理邏輯**
```mermaid
flowchart TD
Start([開始渲染]) --> GetTasks[獲取任務列表]
GetTasks --> FilterByTab[按標籤篩選]
FilterByTab --> FilterBySearch[按搜尋詞篩選]
FilterBySearch --> CheckEmpty{是否有任務?}
CheckEmpty --> |否| ShowEmpty[顯示空狀態]
CheckEmpty --> |是| RenderList[渲染任務列表]
ShowEmpty --> End([結束])
RenderList --> End
```

**圖表來源**
- [gtd-task-manager.html:950-1015](file://gtd-task-manager.html#L950-L1015)

**節來源**
- [gtd-task-manager.html:950-1015](file://gtd-task-manager.html#L950-L1015)

#### toggleComplete() 方法
切換任務完成狀態。

**接口規範**
- 名稱: toggleComplete(id)
- 參數: id (數字類型，任務ID)
- 返回值: 無
- 作用: 切換指定任務的完成狀態

**使用方式**
```javascript
// HTML中直接調用
<button onclick="toggleComplete(123)">完成</button>
```

**節來源**
- [gtd-task-manager.html:1018-1026](file://gtd-task-manager.html#L1018-L1026)

#### deleteTask() 方法
刪除指定任務。

**接口規範**
- 名稱: deleteTask(id)
- 參數: id (數字類型，任務ID)
- 返回值: 無
- 作用: 刪除指定任務並顯示確認對話框

**使用方式**
```javascript
// HTML中直接調用
<button onclick="deleteTask(123)">刪除</button>
```

**節來源**
- [gtd-task-manager.html:1029-1037](file://gtd-task-manager.html#L1029-L1037)

### 事件處理API

#### DOM事件處理
系統使用標準DOM事件處理機制：

**標籤切換事件**
```javascript
// 監聽標籤點擊事件
tab.addEventListener('click', () => {
    // 切換活動標籤
    // 更新currentTab變量
    // 重新渲染任務列表
});
```

**表單提交事件**
```javascript
// 監聽表單提交事件
form.addEventListener('submit', (e) => {
    e.preventDefault(); // 阻止預設提交行為
    // 獲取表單數據
    // 創建新任務
    // 保存到localStorage
    // 重置表單
});
```

**搜尋事件**
```javascript
// 監聽搜尋輸入事件
searchInput.addEventListener('input', (e) => {
    searchQuery = e.target.value.toLowerCase();
    renderTasks(); // 實時更新
});
```

**節來源**
- [gtd-task-manager.html:874-922](file://gtd-task-manager.html#L874-L922)

#### 自定義事件實現
系統實現了多種自定義功能：

**通知系統**
```javascript
function showNotification(message) {
    // 創建通知元素
    // 設置樣式和動畫
    // 自動消失
}
```

**快捷鍵系統**
```javascript
function setupKeyboardShortcuts() {
    document.addEventListener('keydown', (e) => {
        // Ctrl+K: 搜尋
        // Ctrl+N: 新增任務
        // Ctrl+D: 切換主題
        // ?: 顯示快捷鍵提示
        // Escape: 關閉模態框
    });
}
```

**節來源**
- [gtd-task-manager.html:1244-1276](file://gtd-task-manager.html#L1244-L1276)

### 數據格式定義

#### 任務對象結構
任務對象包含以下字段：

| 字段名稱 | 類型 | 必填 | 描述 | 預設值 |
|---------|------|------|------|--------|
| id | number | 是 | 任務唯一識別符 | 系統生成 |
| title | string | 是 | 任務標題 | 空字符串 |
| description | string | 否 | 任務描述 | 空字符串 |
| category | string | 是 | 任務分類 | 'inbox' |
| priority | string | 是 | 優先級 | 'medium' |
| due | string | 否 | 截止時間 | 空字符串 |
| completed | boolean | 是 | 是否完成 | false |
| subtasks | array | 是 | 子任務列表 | [] |
| createdAt | string | 是 | 創建時間 | 系統生成 |
| reminded | boolean | 否 | 是否已提醒 | false |

**分類枚舉值**
- inbox: 收集箱
- next: 下一步行動
- waiting: 等待他人
- project: 項目
- someday: 未來/也許

**優先級枚舉值**
- low: 低
- medium: 中
- high: 高

**節來源**
- [gtd-task-manager.html:892-902](file://gtd-task-manager.html#L892-L902)

#### 子任務對象結構
子任務對象包含以下字段：

| 字段名稱 | 類型 | 必填 | 描述 |
|---------|------|------|------|
| title | string | 是 | 子任務標題 |
| completed | boolean | 是 | 是否完成 |

**節來源**
- [gtd-task-manager.html:1079-1082](file://gtd-task-manager.html#L1079-L1082)

### localStorage接口使用

#### 鍵名定義
系統使用以下localStorage鍵：

| 鍵名 | 用途 | 數據類型 | 描述 |
|------|------|----------|------|
| gtd-tasks | 任務數據 | JSON字符串 | 存儲所有任務對象 |
| gtd-theme | 主題偏好 | 字符串 | 'light' 或 'dark' |

**存取方法**
```javascript
// 讀取任務數據
const tasks = JSON.parse(localStorage.getItem('gtd-tasks')) || [];

// 保存任務數據
localStorage.setItem('gtd-tasks', JSON.stringify(tasks));

// 讀取主題偏好
const theme = localStorage.getItem('gtd-theme');

// 保存主題偏好
localStorage.setItem('gtd-theme', 'dark');
```

**節來源**
- [gtd-task-manager.html:854](file://gtd-task-manager.html#L854)
- [gtd-task-manager.html:1322-1324](file://gtd-task-manager.html#L1322-L1324)
- [gtd-task-manager.html:1095](file://gtd-task-manager.html#L1095)

### Blob API使用說明

#### 文件創建和下載
系統使用Blob API實現任務數據的匯出功能：

**匯出流程**
```mermaid
sequenceDiagram
participant User as 用戶
participant Export as 匯出功能
participant Blob as Blob對象
participant URL as URL對象
participant Browser as 瀏覽器
User->>Export : 點擊匯出按鈕
Export->>Export : 序列化任務數據(JSON)
Export->>Blob : 創建Blob對象
Blob->>URL : 創建對象URL
URL->>Browser : 觸發下載
Browser->>User : 下載文件
Export->>Export : 釋放URL資源
```

**圖表來源**
- [gtd-task-manager.html:1364-1374](file://gtd-task-manager.html#L1364-L1374)

**使用方式**
```javascript
function exportTasks() {
    const data = JSON.stringify(tasks, null, 2);
    const blob = new Blob([data], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'gtd-tasks-YYYY-MM-DD.json';
    a.click();
    URL.revokeObjectURL(url);
}
```

**兼容性**
- 現代瀏覽器完全支持
- IE 10+ 支持
- 移動端瀏覽器支持良好

**節來源**
- [gtd-task-manager.html:1364-1374](file://gtd-task-manager.html#L1364-L1374)

## 依賴關係分析

### 外部依賴
系統不依賴任何外部庫，僅使用原生JavaScript和瀏覽器API：

```mermaid
graph LR
subgraph "原生API"
DOM[DOM API]
Storage[localStorage API]
File[FileReader API]
Blob[Blob API]
Notification[通知API]
Interval[定時器API]
end
subgraph "系統內部"
TaskOps[任務操作]
UIUpdate[界面更新]
DataPersist[數據持久化]
EventHandlers[事件處理器]
end
DOM --> TaskOps
Storage --> DataPersist
File --> TaskOps
Blob --> UIUpdate
Notification --> EventHandlers
Interval --> EventHandlers
```

**圖表來源**
- [gtd-task-manager.html:852-1469](file://gtd-task-manager.html#L852-L1469)

### 內部依賴關係
系統內部組件之間的依賴關係：

```mermaid
graph TD
subgraph "初始化"
Init[DOMContentLoaded事件]
SetupTabs[setupTabs]
SetupForm[setupForm]
SetupSearch[setupSearch]
SetupEditForm[setupEditForm]
end
subgraph "核心功能"
RenderTasks[renderTasks]
ToggleComplete[toggleComplete]
DeleteTask[deleteTask]
SaveTasks[saveTasks]
end
subgraph "工具函數"
UpdateStats[updateStats]
RenderCharts[renderCharts]
ShowNotification[showNotification]
end
Init --> SetupTabs
Init --> SetupForm
Init --> SetupSearch
Init --> SetupEditForm
SetupForm --> RenderTasks
SetupTabs --> RenderTasks
SetupSearch --> RenderTasks
SetupEditForm --> RenderTasks
ToggleComplete --> SaveTasks
DeleteTask --> SaveTasks
SaveTasks --> RenderTasks
RenderTasks --> UpdateStats
RenderTasks --> RenderCharts
```

**圖表來源**
- [gtd-task-manager.html:859-871](file://gtd-task-manager.html#L859-L871)

**節來源**
- [gtd-task-manager.html:859-871](file://gtd-task-manager.html#L859-L871)

## 性能考量
系統在設計時考慮了以下性能優化：

### 數據存儲優化
- 使用localStorage進行持久化存儲
- 避免頻繁的DOM操作
- 批量更新界面

### 渲染優化
- 按需渲染，避免全量重繪
- 搜尋功能實時篩選
- 圖表渲染延遲處理

### 内存管理
- 及時清理事件監聽器
- 釋放Blob對象URL
- 控制通知元素數量

## 故障排除指南

### 常見問題及解決方案

#### 任務數據異常
**問題**: 任務數據顯示異常或無法保存
**原因**: localStorage數據格式錯誤
**解決方案**:
```javascript
try {
    const tasks = JSON.parse(localStorage.getItem('gtd-tasks'));
    if (!Array.isArray(tasks)) {
        throw new Error('數據格式錯誤');
    }
} catch (error) {
    localStorage.removeItem('gtd-tasks'); // 清除錯誤數據
    location.reload(); // 重新加載頁面
}
```

#### 圖表渲染失敗
**問題**: 圖表無法正常顯示
**原因**: 數據計算異常
**解決方案**:
```javascript
function safeRenderChart() {
    try {
        renderCharts();
    } catch (error) {
        console.error('圖表渲染失敗:', error);
        // 降級處理：顯示錯誤信息
    }
}
```

#### Blob下載失敗
**問題**: 匯出功能無法下載文件
**原因**: Blob對象創建失敗
**解決方案**:
```javascript
function safeExportTasks() {
    try {
        const blob = new Blob([JSON.stringify(tasks)], { 
            type: 'application/json' 
        });
        if (blob.size > 0) {
            // 執行下載邏輯
        } else {
            throw new Error('Blob大小為0');
        }
    } catch (error) {
        alert('匯出失敗：' + error.message);
    }
}
```

**節來源**
- [gtd-task-manager.html:1235-1237](file://gtd-task-manager.html#L1235-L1237)

### 錯誤處理最佳實踐
- 使用try-catch包裝異步操作
- 提供降級處理方案
- 顯示友好的錯誤信息
- 實施數據驗證和清理

## 結論
GTD任務管理系統提供了完整的任務管理功能，包括任務創建、編輯、刪除、分類、搜尋、統計等功能。系統採用純JavaScript實現，無需外部依賴，具有良好的兼容性和可維護性。所有公共API都經過精心設計，提供了清晰的接口規範和完整的錯誤處理機制。

## 附錄

### 方法調用示例

#### 基本任務操作
```javascript
// 新增任務
document.getElementById('task-form').addEventListener('submit', function(e) {
    e.preventDefault();
    const task = {
        id: Date.now(),
        title: document.getElementById('task-title').value,
        category: 'inbox',
        priority: 'medium',
        completed: false,
        subtasks: []
    };
    tasks.unshift(task);
    saveTasks();
    renderTasks();
});

// 切換完成狀態
function toggleComplete(id) {
    const task = tasks.find(t => t.id === id);
    if (task) {
        task.completed = !task.completed;
        saveTasks();
        renderTasks();
    }
}

// 刪除任務
function deleteTask(id) {
    if (confirm('確定要刪除這個任務嗎？')) {
        tasks = tasks.filter(t => t.id !== id);
        saveTasks();
        renderTasks();
    }
}
```

### 版本管理和向後兼容性

#### 版本控制策略
- 使用語義化版本控制
- 保持API向後兼容
- 提供過渡期支持

#### 向後兼容性考慮
- 不破壞性地修改數據結構
- 提供數據遷移機制
- 保持事件處理器穩定

### 第三方集成指南

#### API集成步驟
1. 引入gtd-task-manager.html文件
2. 確保DOM結構完整
3. 調用初始化函數
4. 監聽相關事件

#### 集成注意事項
- 確保localStorage可用
- 處理瀏覽器兼容性問題
- 實施適當的錯誤處理
- 遵循CORS和安全策略

**節來源**
- [gtd-task-manager.html:859-871](file://gtd-task-manager.html#L859-L871)