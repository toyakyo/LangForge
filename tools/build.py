"""用 PyInstaller 打包目前平台的 LangForge（onefile），產出在 dist/。

GitHub Actions 與本機共用：  python tools/build.py
langforge.py 由 main.py 在執行期以檔案路徑載入，PyInstaller 分析不到它的 import，
所以套件與模組要在這裡明列。
"""
import os
import re
import sys

import PyInstaller.__main__

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)

with open("langforge/core/langforge.py", encoding="utf-8") as f:
    if not re.search(r"^IS_OEM\s*=\s*False\b", f.read(), re.M):
        raise SystemExit("IS_OEM 必須是 False 才能打包公開版")

args = [
    "main.py", "--name=LangForge", "--onefile", "--clean", "--noconfirm",
    "--add-data=langforge/asset:langforge/asset",
    "--add-data=langforge/core:langforge/core",
    "--add-data=favicon.ico:.",
    "--add-data=third_party_licenses.txt:.",
]
args += [f"--collect-all={p}" for p in ("mistralai", "google", "anthropic", "openai", "groq")]

hidden = [
    "tkinter", "tkinter.ttk", "tkinter.filedialog", "tkinter.messagebox", "tkinter.font",
    "tkinter.scrolledtext", "tkinter.simpledialog", "tkinter.colorchooser",
    "PIL.Image", "PIL.ImageDraw", "PIL.ImageFont", "PIL.ImageTk", "PIL.ImageGrab",
    "PIL.ImageChops", "PIL.ImageStat",
    "sqlite3", "uuid", "locale", "datetime", "hashlib", "webbrowser",
]
if sys.platform == "win32":
    hidden += ["keyboard", "win32gui", "win32con", "win32api", "win32process",
               "win32clipboard", "pywintypes"]
    args += ["--noconsole", "--icon=favicon.ico"]
args += [f"--hidden-import={m}" for m in hidden]

# chardet 是 LGPL：排除後 requests 改用 charset-normalizer（MIT）。其餘為已移除的 OCR 相依。
args += [f"--exclude-module={m}" for m in
         ("chardet", "easyocr", "torch", "torchvision", "cv2", "scipy", "skimage", "numpy")]

PyInstaller.__main__.run(args)
