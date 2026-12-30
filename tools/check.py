"""核对签名：必须和程序里写死的公钥（tools/update.pub）对得上，否则朋友那边一律装不上。
用法：python3 tools/check.py 版本号 包所在的文件夹"""
import base64
import hashlib
import sys

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

ver, where = sys.argv[1:]
text = lambda f: base64.b64decode(open(f).read()).decode().splitlines()
pub = base64.b64decode(text('tools/update.pub')[1])
key = Ed25519PublicKey.from_public_bytes(pub[10:])
for f in 'DesktopPet-setup.exe', 'DesktopPet.app.tar.gz':
    t = text(f'{where}/{f}.sig')
    sig, note = base64.b64decode(t[1]), t[2].removeprefix('trusted comment: ')
    if sig[:2] != b'ED' or sig[2:10] != pub[2:10]:
        sys.exit(f'{f}：不是用这把钥匙签的')
    key.verify(sig[10:], hashlib.blake2b(open(f'{where}/{f}', 'rb').read()).digest())
    key.verify(base64.b64decode(t[3]), sig[10:] + note.encode())
    if note.split('\t')[-1] != 'version:' + ver:
        sys.exit(f'{f}：签名里的版本号不对，{note}')
    print('签名没问题：', f)
