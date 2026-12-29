# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""fat.py OUT ARM64 ARM64E: one library for both kinds of processor. Both parts come out of the linker as arm64; the second is marked arm64e
here, for the system's own programs load nothing else, and the checksum of its first page is put right."""
import hashlib, struct, sys

def arm64e(b):
    b = bytearray(b)
    b[8:12] = struct.pack('<I', 0x80000002)
    at, count = 32, struct.unpack_from('<I', b, 16)[0]
    for _ in range(count):
        cmd, size = struct.unpack_from('<II', b, at)
        if cmd == 0x1d:  # LC_CODE_SIGNATURE
            sig = struct.unpack_from('<I', b, at + 8)[0]
            for i in range(struct.unpack_from('>I', b, sig + 8)[0]):
                kind, off = struct.unpack_from('>II', b, sig + 12 + 8 * i)
                if kind == 0:  # code directory
                    cd = sig + off
                    hashes, = struct.unpack_from('>I', b, cd + 16)
                    limit, = struct.unpack_from('>I', b, cd + 32)
                    length, algo, _, page = struct.unpack_from('4B', b, cd + 36)
                    assert (length, algo) == (32, 2)
                    b[cd + hashes:cd + hashes + 32] = hashlib.sha256(b[:min(limit, 1 << page)]).digest()
                    return bytes(b)
        at += size
    raise SystemExit('no code signature')

a, e = open(sys.argv[2], 'rb').read(), arm64e(open(sys.argv[3], 'rb').read())
A = 1 << 14
at2 = (A + len(a) + A - 1) // A * A
out = bytearray(struct.pack('>II', 0xcafebabe, 2))
out += struct.pack('>5I', 0x0100000c, 0, A, len(a), 14) + struct.pack('>5I', 0x0100000c, 0x80000002, at2, len(e), 14)
out += bytes(A - len(out)) + a
out += bytes(at2 - len(out)) + e
open(sys.argv[1], 'wb').write(out)
