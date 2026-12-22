============================================================
高醫組織學實驗第三次｜GitHub Pages 部署與搬圖步驟
============================================================

【第一步：從電腦版 Anki 一鍵搬出 263 張圖片（約 3 秒）】
1. 先將本壓縮檔解壓縮到電腦桌面的一個新資料夾（例如 histo-lab3）。
2. 在「copy_images.ps1」檔案上按右鍵 → 點選「使用 PowerShell 執行」。
   （若跳出執行原則警告，直接輸入 Y 按 Enter 即可）
3. 執行完畢後，資料夾裡會自動多出兩個資料夾：
   - images/          （裝著全部 263 張已改好乾淨檔名的圖片，點兩下 index.html 就能立刻本機試玩！）
   - upload_batches/  （已經幫你貼心分成 batch1(90張)、batch2(90張)、batch3(83張)，專門應付 GitHub 網頁版單次 100 檔上限！）

【第二步：上傳到新的 GitHub Repository（約 2 分鐘）】
1. 到 GitHub 建立一個新的 Public Repository（例如 kmu-histo-lab3），勾選「Add a README file」建立。
2. 先上傳主網頁：點「Add file」→「Upload files」→ 把「index.html」拖進去 → 按「Commit changes」。
3. 建立 images 資料夾並分 3 批上傳圖片：
   - 點「Add file」→「Create new file」，在檔名欄位輸入「images/keep.txt」，拉到下面按「Commit changes」（這樣就建好 images 資料夾了）。
   - 點進剛剛建好的「images」資料夾，按「Add file」→「Upload files」：
     * 第 1 批：打開電腦的 upload_batches/batch1 → 全選 (Ctrl+A) → 拖進網頁 → Commit changes
     * 第 2 批：再按 Add file → Upload files → 打開 batch2 → 全選 (Ctrl+A) → 拖進網頁 → Commit changes
     * 第 3 批：再按 Add file → Upload files → 打開 batch3 → 全選 (Ctrl+A) → 拖進網頁 → Commit changes

【第三步：開啟 GitHub Pages 產生網址】
1. 進入倉庫上方的「Settings」→ 左側選單「Pages」。
2. 在 Branch 選擇「main」→ 資料夾選「/ (root)」→ 按「Save」。
3. 等約 1～2 分鐘重新整理，最上方就會出現你的專屬跑台網址（電腦跟手機都能開！）。
4. 考完試後：到 Settings → 拉到最底 Danger Zone → 改成 Private 或刪除倉庫即可瞬間下線。
