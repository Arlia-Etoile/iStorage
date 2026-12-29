# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""deb.py ID NAME DESCRIPTION LIBRARY... -- PROGRAM...: packages of build/ for the three ways a jailbreak lays out its files."""
import gzip, io, sys, tarfile, time

ident, name, about, *rest = sys.argv[1:]
cut = rest.index('--')
libs, programs = rest[:cut], rest[cut + 1:]
version = open('VERSION').read().strip()
HOME = f'https://github.com/Arlia-Etoile/{name}'
NOTE = 'Clean-up and clearing delete for good. Only run on iDroid (iOS 27) so far, not yet on an iPhone or iPad.'
KINDS = {'rootless': ('iphoneos-arm64', 'var/jb/'), 'roothide': ('iphoneos-arm64e', ''), 'rootful': ('iphoneos-arm', '')}

def tar(files):
    raw, seen = io.BytesIO(), set()
    with tarfile.open(fileobj=raw, mode='w', format=tarfile.USTAR_FORMAT) as t:
        for path, data, mode in files:
            parts = path.split('/')[:-1]
            for i in range(len(parts)):
                d = './' + '/'.join(parts[:i + 1])
                if parts[i] != '.' and d not in seen:
                    seen.add(d)
                    x = tarfile.TarInfo(d); x.type, x.mode, x.mtime = tarfile.DIRTYPE, 0o755, stamp
                    x.uname, x.gname = 'root', 'wheel'
                    t.addfile(x)
            x = tarfile.TarInfo('./' + path); x.size, x.mode, x.mtime, x.uname, x.gname = len(data), mode, stamp, 'root', 'wheel'
            t.addfile(x, io.BytesIO(data))
    return gzip.compress(raw.getvalue(), mtime=stamp)

stamp = int(time.time())
for kind, (arch, root) in KINDS.items():
    # Rootless and roothide systems keep tweaks in usr/lib/TweakInject; MobileSubstrate/DynamicLibraries is at most a link to it there.
    tweaks = root + ('Library/MobileSubstrate/DynamicLibraries' if kind == 'rootful' else 'usr/lib/TweakInject')
    # A rootless system may load tweaks by itself, with no loader package installed: iDroid does.
    needs = 'Depends: firmware (>= 15.0)\nRecommends: ellekit | mobilesubstrate' if kind == 'rootless' else 'Depends: firmware (>= 15.0), ellekit | mobilesubstrate'
    files = []
    for l in libs:
        for ext, mode in ('.dylib', 0o755), ('.plist', 0o644):
            files.append((f'{tweaks}/{l}{ext}', open(f'build/{l}{ext}', 'rb').read(), mode))
    files += [(f'{root}usr/libexec/{p}', open(f'build/{p}', 'rb').read(), 0o755) for p in programs]
    notice = f'{name}\nRequired Notice: Copyright (C) 2026 Arlia-Etoile ({HOME})\nLicense: PolyForm Noncommercial 1.0.0, https://polyformproject.org/licenses/noncommercial/1.0.0\nFree for noncommercial use. Commercial use needs a paid license: {HOME}/issues\nSource: {HOME}\n'
    files.append((f'{root}usr/share/doc/com.arlia-etoile.{ident}/copyright', notice.encode(), 0o644))
    size = sum(len(f[1]) for f in files) // 1024 + 1
    control = (f'Package: com.arlia-etoile.{ident}\nName: {name}\nVersion: {version}\nArchitecture: {arch}\nInstalled-Size: {size}\n'
               f'{needs}\nMaintainer: Arlia-Etoile\nAuthor: Arlia-Etoile\nSection: Tweaks\nHomepage: {HOME}\nDescription: {about}\n {NOTE}\n')
    out = f'build/{ident}_{version}_{kind}.deb'
    with open(out, 'wb') as f:
        f.write(b'!<arch>\n')
        for member, data in ('debian-binary', b'2.0\n'), ('control.tar.gz', tar([('control', control.encode(), 0o644)])), ('data.tar.gz', tar(files)):
            f.write(f'{member:<16}{stamp:<12}{0:<6}{0:<6}{100644:<8}{len(data):<10}`\n'.encode() + data + b'\n' * (len(data) & 1))
    print(out)
