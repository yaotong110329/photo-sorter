@echo off
setlocal
cd /d %~dp0
if not exist .venv (
  python -m venv .venv
)
call .venv\Scripts\activate
python -m pip install -r requirements.txt
pyinstaller --noconsole --name "照片快速分類" --icon "app\resources\app.ico" --add-data "app\resources;app\resources" app\main.py
echo Build finished. Check dist folder.
