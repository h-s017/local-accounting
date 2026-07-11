# 本機記帳簿

這是本機瀏覽器記帳工具，可部署成 GitHub Pages 靜態網站。

GitHub Pages 只提供程式頁面，資料不會上傳到 GitHub。流水帳與設定保存在目前瀏覽器的 `localStorage`，收據／發票附件保存在目前瀏覽器的 `IndexedDB`。

更換裝置、改用其他瀏覽器、清除網站資料、重設瀏覽器或重灌系統前，請先匯出 JSON 備份，並另外保存原始發票／收據附件。

## 功能

- localStorage 儲存流水帳與設定
- IndexedDB 儲存收據／發票附件
- 完整 CSV 匯出
- 外帳 CSV 匯出
- 內帳 CSV 匯出
- JSON 備份／匯入
- 月報與申報檢查
- 內帳月報
- 內外帳合計月報
- 現金流分析
- 損益分析
- 會計科目彙總
- PWA 離線快取

## 使用方式

直接開啟 `index.html`，或將 repo 發布到 GitHub Pages。

第一次使用不需要登入，也不需要設定任何伺服器。新增資料後，資料會留在同一個瀏覽器中；重新整理頁面仍可看到已儲存的流水帳。

附件只存放在目前瀏覽器的 IndexedDB。JSON 備份包含流水帳資料，但不包含附件檔案本體。

## 備份提醒

- 每週匯出完整 CSV
- 每週備份 JSON
- 每月匯出外帳 CSV 與內帳 CSV
- 原始發票／收據另外保存

## GitHub Pages

此專案是純前端靜態網站。可在 GitHub repo 的 Pages 設定中選擇 `main` branch 與 root 目錄發布。

發布後網址通常為：

```text
https://h-s017.github.io/local-accounting/
```

## 資料位置

目前版本使用獨立的中性本機儲存 key，不會讀取其他記帳工具留下的資料：

```text
localAccountingEntries
localAccountingSettings
localAccountingDB
localAccountingReceipts
```

這些 key 只存在使用者目前瀏覽器中。
