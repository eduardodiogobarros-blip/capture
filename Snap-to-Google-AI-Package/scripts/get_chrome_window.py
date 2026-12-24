#!/usr/bin/env python3
import sys
import ast
import json
import subprocess

def get_chrome_window_id():
    try:
        raw = subprocess.check_output([
            "gdbus", "call", "--session",
            "--dest", "org.gnome.Shell",
            "--object-path", "/org/gnome/Shell/Extensions/Windows",
            "--method", "org.gnome.Shell.Extensions.Windows.List"
        ], stderr=subprocess.DEVNULL, text=True).strip()

        windows = json.loads(ast.literal_eval(raw)[0])
        for w in windows:
            if "chrome" in w.get("wm_class", "").lower():
                return w["id"]
    except Exception:
        pass
    return None

if __name__ == "__main__":
    win_id = get_chrome_window_id()
    if win_id is not None:
        print(win_id)
