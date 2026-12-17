"""本地课程网站服务：启动静态服务器并自动打开浏览器。

如果端口已被占用（例如之前启动过），直接打开浏览器即可。
"""
from __future__ import annotations

import functools
import http.server
import pathlib
import socket
import socketserver
import sys
import threading
import webbrowser

ROOT = pathlib.Path(__file__).resolve().parent / "agent-study"
PORT = 8765
URL = f"http://127.0.0.1:{PORT}/index.html"


def port_in_use() -> bool:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
        sock.settimeout(0.5)
        return sock.connect_ex(("127.0.0.1", PORT)) == 0


def open_browser() -> None:
    try:
        webbrowser.open(URL)
    except Exception as exc:  # pragma: no cover - 仅兜底
        print(f"无法自动打开浏览器，请手动访问: {URL} ({exc})")


if port_in_use():
    open_browser()
    sys.exit(0)

handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory=str(ROOT))
socketserver.ThreadingTCPServer.allow_reuse_address = True

with socketserver.ThreadingTCPServer(("127.0.0.1", PORT), handler) as httpd:
    threading.Timer(0.8, open_browser).start()
    print(f"课程网站已启动: {URL}")
    print("关闭此窗口即可停止本地网站服务。")
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
