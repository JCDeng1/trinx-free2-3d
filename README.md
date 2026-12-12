# Trinx Free 2.0 立體拆解圖

> 🌐 **直接線上體驗（Live Demo）**：[https://jcdeng1.github.io/trinx-free2-3d/](https://jcdeng1.github.io/trinx-free2-3d/)

一個純前端網頁：用 3D 模型拆解我的 Trinx Free 2.0，內容包括零件說明、實拍照片、**3×8 傳動模擬**、**調校精靈與半內走線 X 光透視**、**齒比與車速計算機**、故障診斷、工具與扭力、保養紀錄（含 JSON 匯出備份）、零件清單、換牙盤計畫、修車模式與離線 PWA 支援。

## 怎麼打開

- **最快方式（線上直接開）**：直接開啟上方的 GitHub Pages 網址 [https://jcdeng1.github.io/trinx-free2-3d/](https://jcdeng1.github.io/trinx-free2-3d/) 即可使用（若要本機開發或離線存檔測試，可使用下方本機啟動方式）。

這個網頁會讀取同一個資料夾裡的模型與照片，所以**不能直接雙擊 index.html**（瀏覽器會擋）。

### 方法一：Windows 一鍵啟動（最簡單）

直接雙擊資料夾裡的 `start.bat`，會自動啟動本機伺服器並打開 `http://localhost:8000`。
終端機還會顯示同一個 Wi-Fi 下的區域網路網址（例如 `http://192.168.x.x:8000`），用手機瀏覽器打開後即可「加入主畫面」，第一次載入完成後連地下室或戶外沒網路也能離線使用。

### 方法二：指令啟動

```
cd trinx-free2-3d
node server.mjs
```

（若沒有 Node.js，也可以用 `python3 -m http.server 8000`）

- 首次載入需要連網抓取 three.js 與 Google 字型；之後 Service Worker（`sw.js`）會自動快取模型與靜態資源供離線使用。
- 保養紀錄、工具打勾、零件備註與主題設定預設存在瀏覽器的 `localStorage`，並可在「保養紀錄 → 資料備份與還原」匯出 / 匯入 JSON 備份。
- 免費靜態託管建議：整個資料夾為純靜態網頁，可直接免費上傳到 **GitHub Pages** 或 **Cloudflare Pages**，免付費就能從任何手機隨時開啟。

## 檔案

| 檔案 | 內容 |
|---|---|
| `index.html` | 主網頁：HTML、CSS、JavaScript（含 3D 拆解、傳動模擬、齒比計算與維修工具） |
| `start.bat` | Windows 一鍵啟動腳本 |
| `server.mjs` | 零依賴 Node.js 本機與區網靜態伺服器 |
| `manifest.json` / `sw.js` / `icon.svg` | 離線 PWA 設定、快取 Service Worker 與圖示 |
| `photos/*.jpg` | 我的車的實拍照片（從自己拍的照片裁切），檔名就是零件 id |
| `models/*.json` | 卡鉗和左右踏板的寫實 3D 模型（glTF JSON 格式，資料內嵌，經 meshopt 壓縮） |
| `AI_CONTEXT.md` | 給其他 AI 看的背景說明：車子規格、程式結構、怎麼改 |
| `LICENSE-models.md` | 3D 模型的授權與出處 |

## 授權

`models/` 裡的模型改自開放授權模型 Carbon Frame Bike（CC BY-SA 4.0），詳見 LICENSE-models.md。照片是我自己拍的。
