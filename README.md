# 本機記帳簿

這是本機優先的瀏覽器記帳工具，可部署成 GitHub Pages 靜態網站，並可選擇使用 Supabase 在電腦與手機同步。

GitHub Pages 只提供程式頁面，不保存記帳資料。未設定雲端時，流水帳與設定保存在目前瀏覽器的 `localStorage`，收據／發票附件保存在目前瀏覽器的 `IndexedDB`。

設定 Supabase 後，可用同一個 Email 登入，在不同裝置間手動「上傳到雲端」或「從雲端下載」。

## 功能

- localStorage 儲存本機流水帳與設定
- IndexedDB 儲存本機收據／發票附件
- Supabase Auth Email 登入連結
- Supabase Database 儲存同步資料
- Supabase Storage 儲存同步附件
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

## Supabase 設定

1. 建立 Supabase project。
2. 到 SQL Editor 執行 `supabase-schema.sql`。
3. 到 Authentication 設定允許 Email 登入。
4. 在網站的「雲端同步」區填入 Project URL 與 publishable/anon key。
5. 輸入 Email，按「寄登入連結」。
6. 點擊信中的登入連結，回到網站後即可上傳或下載。

請只在前端填入 publishable/anon key。不要把 service role key 或任何 secret 放進 repo 或網頁。

## 同步方式

這個版本採用手動同步：

- 電腦新增資料後，按「上傳到雲端」
- 手機用同一個 Email 登入後，按「從雲端下載」
- 手機修改後，也要按「上傳到雲端」
- 另一台裝置再按「從雲端下載」

上傳會以目前裝置的資料覆蓋雲端資料；下載會以雲端資料覆蓋目前裝置資料。覆蓋前會跳出確認。

## 備份提醒

- 每週匯出完整 CSV
- 每週備份 JSON
- 每月匯出外帳 CSV 與內帳 CSV
- 原始發票／收據另外保存

JSON 備份包含流水帳資料，但不包含附件檔案本體。

## GitHub Pages

此專案是純前端靜態網站。可在 GitHub repo 的 Pages 設定中選擇 `main` branch 與 root 目錄發布。

發布後網址通常為：

```text
https://h-s017.github.io/local-accounting/
```

## 本機資料位置

本機資料使用獨立的中性儲存 key：

```text
localAccountingEntries
localAccountingSettings
localAccountingCloudSettings
localAccountingDB
localAccountingReceipts
```
