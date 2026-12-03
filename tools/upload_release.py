"""Create the v0.1.0 release and upload the baseline flash image as an asset."""
import json
import os
import urllib.request
from pathlib import Path

OWNER, REPO = "an692", "sishi-fw"
TOKEN = os.environ["GITHUB_TOKEN"]
API = f"https://api.github.com/repos/{OWNER}/{REPO}"
ROOT = Path(__file__).resolve().parent.parent
BIN = ROOT / "firmware" / "dumps" / "epd-flash-full.bin"


def call(url, method="GET", data=None, headers=None, raw=False):
    h = {
        "Authorization": f"token {TOKEN}",
        "Accept": "application/vnd.github+json",
        "User-Agent": "sishi-fw-tool",
    }
    h.update(headers or {})
    req = urllib.request.Request(url, data=data, headers=h, method=method)
    with urllib.request.urlopen(req, timeout=120) as r:
        body = r.read()
        return (r.status, body if raw else json.loads(body or b"{}"))


BODY = """基线：设备现状取证完成。

- 设备固件 `epd_frame`（IDF v5.3.5-dirty，2026-11-29 构建）的完整 4MB flash 镜像
- sha256 `9c391608bf46a93f628f092cc0bba772a245662e7dfc15d5ea1e0a32414aa657`
- 源码已丢失，此镜像是唯一可回滚基线，请勿覆盖
- 烧录：`esptool --port COM5 --baud 115200 write_flash 0x0 epd-flash-full.bin`
"""

try:
    status, rel = call(f"{API}/releases/tags/v0.1.0")
except urllib.error.HTTPError as e:
    if e.code != 404:
        raise
    status, rel = 404, {}
if status == 404:
    status, rel = call(
        f"{API}/releases",
        method="POST",
        data=json.dumps(
            {"tag_name": "v0.1.0", "name": "v0.1.0 基线固件", "body": BODY, "draft": False, "prerelease": False}
        ).encode(),
        headers={"Content-Type": "application/json"},
    )
print(f"release: {rel.get('html_url')} (id {rel.get('id')})")

existing = {a["name"] for a in rel.get("assets", [])}
if BIN.name in existing:
    print("asset already uploaded")
else:
    blob = BIN.read_bytes()
    name = BIN.name
    req = urllib.request.Request(
        f"https://uploads.github.com/repos/{OWNER}/{REPO}/releases/{rel['id']}/assets?name={name}",
        data=blob,
        headers={
            "Authorization": f"token {TOKEN}",
            "Content-Type": "application/octet-stream",
            "User-Agent": "sishi-fw-tool",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=300) as r:
        asset = json.loads(r.read())
    print(f"asset: {asset['name']} {asset['size']} bytes -> {asset['browser_download_url']}")
