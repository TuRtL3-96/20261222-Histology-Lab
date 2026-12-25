================================================================
  高醫組織學全學期 665 片圖譜網站｜v2 修正版上傳步驟
================================================================

【v2 修正重點】
  已修復舊版 sync_all_images.ps1 在 PowerShell 陣列攤平導致抓不到圖的 Bug，
  並新增 Windows 直接雙擊即可執行的「點我一鍵抓圖.bat」！

【3 步驟完工】
  1. 解壓縮這個 ZIP 到電腦任一個資料夾。
  2. ▶ Windows：直接滑鼠連點兩下「點我一鍵抓圖.bat」（會自動產出 images/ 內的 402 張壓縮 JPG）。
     ▶ Mac：打開終端機，輸入 bash 後把 sync_all_images_mac.sh 拖進去按 Enter。
  3. 上傳到 GitHub：
     - 把 index.html 和整個 data/ 資料夾上傳到 GitHub 專案根目錄。
     - 把剛剛產生的 images/ 裡 402 張新 JPG 上傳到 GitHub 的 images/ 資料夾。
     - 等約 30 秒，開網頁按 Ctrl + Shift + R（Mac 為 Cmd + Shift + R）強制重整即可！
