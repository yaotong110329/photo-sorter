# 照片快速分類

Windows 本機桌面程式，用人工快捷鍵快速分類勤務照片。不使用 OCR、AI、雲端 API 或網路服務。

## 功能

- 選擇工作根目錄。
- 自訂快捷鍵與分類資料夾，設定會保留到下次使用。
- 掃描 `jpg`、`jpeg`、`png`、`webp`。
- 自然排序檔名。
- 快捷鍵 `1` 到 `5` 移動到指定崗哨。
- `Space` 跳過，`Enter` 重複上一筆分類，`Backspace` 復原上一筆分類。
- SQLite 紀錄操作。
- Excel / CSV 報表服務。

## 安裝

```powershell
cd C:\Users\yaoto\Documents\Codex\2026-07-05\windows-x-ocr-ai-1-5\photo_sorter
python -m venv .venv
.\.venv\Scripts\activate
python -m pip install -r requirements.txt
```

## 啟動

```powershell
python app\main.py
```

或直接執行：

```powershell
start_app.bat
```

## 照片資料夾

```text
照片資料夾/
├─ IMG_001.jpg
├─ IMG_002.jpg
├─ 南公/
└─ 南海/
```

## 實際分類流程

1. 按 `選擇資料夾`。
2. 在右側新增快捷鍵與分類資料夾，例如 `1 南公`、`2 南海`。
3. 按 `建立分類資料夾`。
4. 按 `開始分類`。
5. 看照片後按快捷鍵，照片會移到指定資料夾。

## 快捷鍵

- 自訂快捷鍵：移到自訂分類資料夾。
- `Space`：跳過
- `Enter`：重複上一筆分類
- `Backspace`：復原上一筆分類
- `R`：順時針旋轉
- `Shift + R`：逆時針旋轉
- `0`：重設檢視
- `+` / `-`：縮放
- `Esc`：離開確認

## 測試

```powershell
python -m pytest
```

## 打包 exe

```powershell
build_exe.bat
```

輸出在 `dist` 資料夾。

## 已知限制

- 目前是最小可執行版本。
- 斷點續作提示、跳過照片再處理選單、完整完成畫面資料夾開啟功能待補。
- 圖示與版本資訊待正式 release 前補齊。
