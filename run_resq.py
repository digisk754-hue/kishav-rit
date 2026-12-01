"""One-command launcher for the RESQ AI website on http://127.0.0.1:8080."""

from __future__ import annotations

import os
import sys
import threading
import time
import webbrowser
from pathlib import Path

import uvicorn

ROOT = Path(__file__).resolve().parent
BACKEND_DIR = ROOT / "backend"
sys.path.insert(0, str(BACKEND_DIR))


def _open_browser() -> None:
    time.sleep(1.5)
    webbrowser.open("http://127.0.0.1:8080")


def main() -> None:
    os.chdir(BACKEND_DIR)
    threading.Thread(target=_open_browser, daemon=True).start()
    print("RESQ AI website starting at http://127.0.0.1:8080 (Press Ctrl+C to stop)")
    uvicorn.run("app.main:app", host="127.0.0.1", port=8080, log_level="info")


if __name__ == "__main__":
    main()
