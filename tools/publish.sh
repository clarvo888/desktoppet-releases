#!/bin/bash
# 发布一版：给 next/ 里的两个包签名，放到 v版本号/ 下面，再改 latest.json。
# next/ 里要有：DesktopPet-setup.exe、DesktopPet.app.tar.gz、info.json（{"version":"0.4.0","notes":"这版改了什么"}）
# 签名钥匙从环境变量 TAURI_SIGNING_PRIVATE_KEY 读（没有密码），绝不能放进仓库。用法：bash tools/publish.sh
set -euo pipefail; cd "$(dirname "$0")/.."
: "${TAURI_SIGNING_PRIVATE_KEY:?没有签名钥匙}"; export TAURI_SIGNING_PRIVATE_KEY_PASSWORD=${TAURI_SIGNING_PRIVATE_KEY_PASSWORD:-}
V=$(python3 -c 'import json;print(json.load(open("next/info.json"))["version"])')
[[ $V =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "版本号不对：$V"; exit 1; }
[ ! -e "v$V" ] || { echo "v$V 已经发过了，换个版本号"; exit 1; }
for f in DesktopPet-setup.exe DesktopPet.app.tar.gz; do npx -y @tauri-apps/cli@2.13.1 signer sign --app-version "$V" "next/$f" >/dev/null; done
python3 tools/check.py "$V" next
mkdir "v$V"; mv next/DesktopPet-setup.exe{,.sig} next/DesktopPet.app.tar.gz{,.sig} "v$V/"
python3 - "$V" <<'P'
import datetime, json, os, sys, zipfile, tarfile, io
v = sys.argv[1]; info = json.load(open('next/info.json')); url = f'https://raw.githubusercontent.com/clarvo888/desktoppet-releases/main/v{v}/'
item = lambda f: {'signature': open(f'v{v}/{f}.sig').read().strip(), 'url': url + f}
win, mac = item('DesktopPet-setup.exe'), item('DesktopPet.app.tar.gz')
json.dump({'version': v, 'notes': info.get('notes', ''), 'pub_date': datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ'),
  'platforms': {'windows-x86_64': win, 'darwin-aarch64': mac, 'darwin-x86_64': mac}}, open('latest.json', 'w'), ensure_ascii=False, indent=2)
# 第一次安装用的两个 zip，README 里的下载链接指向它们，永远是最新版
with zipfile.ZipFile('DesktopPet-Windows.zip', 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z: z.write(f'v{v}/DesktopPet-setup.exe', 'DesktopPet-Windows.exe')
with zipfile.ZipFile('DesktopPet-Mac.zip', 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z, tarfile.open(f'v{v}/DesktopPet.app.tar.gz') as t:
    for m in t:
        i = zipfile.ZipInfo(m.name + ('/' if m.isdir() else ''), (2026, 1, 1, 0, 0, 0)); i.create_system = 3; i.compress_type = zipfile.ZIP_DEFLATED
        i.external_attr = ((0o040000 if m.isdir() else 0o100000) | m.mode) << 16 | (0x10 if m.isdir() else 0); z.writestr(i, b'' if m.isdir() else t.extractfile(m).read())
os.remove('next/info.json')
P
echo "v$V 准备好了"
