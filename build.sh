#!/usr/bin/env bash
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
# Builds the libraries into build/, and packages for each kind of jailbreak with "./build.sh deb". Needs Linux (or WSL), Python 3 and the
# Android NDK, whose clang and lld can make iOS libraries; no Apple SDK is used. Set ANDROID_NDK_HOME to the NDK's folder.
set -euo pipefail
cd "$(dirname "$0")"
: "${ANDROID_NDK_HOME:?set ANDROID_NDK_HOME to the Android NDK folder}"
BIN=$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64/bin
MIN=15.0
OBJC='^_(objc|OBJC_(CLASS|METACLASS)_._NSObject|OBJC_EH|sel_|class_|object_|method_|protocol|_objc)'
mkdir -p build

stub() { # INSTALL_NAME SYMBOLS FILE: a list of what a system library exports, for the linker
  printf -- '--- !tapi-tbd\ntbd-version: 4\ntargets: [ arm64-ios ]\ninstall-name: %s\nexports:\n  - targets: [ arm64-ios ]\n    symbols: [ %s ]\n...\n' "$1" "$2" > "$3"
}
pick() { grep -E "$1" "$W/names" | paste -sd, || true; }

slice() { # NAME OUT CLANG_FLAGS...
  local name=$1 out=$2; shift 2
  "$BIN/clang" -target arm64-apple-ios$MIN "$@" -O2 -ffreestanding -nostdlibinc \
    -fno-stack-protector -Iinclude -Isrc -Wno-everything ${CFLAGS:-} -c "$W/in.m" -o "$W/o.o"
  "$BIN/llvm-nm" -u "$W/o.o" | awk '{print $NF}' > "$W/undefined"
  grep -vE "$OBJC" "$W/undefined" > "$W/names" || true
  local libs=("$W/system.tbd" "$W/objc.tbd") f=/System/Library/Frameworks x
  stub /usr/lib/libobjc.A.dylib "$(grep -E "$OBJC" "$W/undefined" | paste -sd, || true)" "$W/objc.tbd"
  stub /usr/lib/libSystem.B.dylib "dyld_stub_binder, $(grep -vE '^_{1,3}(CG|CF|kCF|OBJC_CLASS)|^_NS' "$W/names" | paste -sd, || true)" "$W/system.tbd"
  x=$(pick '^_NS|_NS(Number|Constant.*)$'); [ -z "$x" ] || { stub $f/Foundation.framework/Foundation "$x" "$W/fn.tbd"; libs+=("$W/fn.tbd"); }
  x=$(pick '^_CG'); [ -z "$x" ] || { stub $f/CoreGraphics.framework/CoreGraphics "$x" "$W/cg.tbd"; libs+=("$W/cg.tbd"); }
  x=$(grep -E '^_{1,3}(CF|kCF|OBJC_CLASS)' "$W/names" | grep -vE '_NSNumber$' | paste -sd, || true); [ -z "$x" ] || { stub $f/CoreFoundation.framework/CoreFoundation "$x" "$W/cf.tbd"; libs+=("$W/cf.tbd"); }
  "$BIN/ld64.lld" -arch arm64 -platform_version ios $MIN $MIN -dylib -install_name "@rpath/$name.dylib" \
    -fixup_chains -init_offsets -adhoc_codesign "$W/o.o" "${libs[@]}" -o "$out"
}

build() { # SOURCE NAME
  W=$(mktemp -d)
  # Text outside ASCII goes in as escapes, so that constant strings stay plain UTF-8.
  python3 - "src/$1" "$W/in.m" <<'P'
import sys
s = open(sys.argv[1], encoding='utf8').read()
open(sys.argv[2], 'w', encoding='ascii', newline='\n').write(
    ''.join(c if ord(c) < 128 else ''.join('\\%03o' % b for b in c.encode()) for c in s))
P
  slice "$2" "$W/arm64" -mcpu=apple-a8
  slice "$2" "$W/arm64e" -mcpu=apple-a13 -DFX_PAC=1
  python3 tools/fat.py "build/$2.dylib" "$W/arm64" "$W/arm64e"
  cp "filters/$2.plist" build/
  rm -r "$W"
  echo "build/$2.dylib"
}

build Storage.m iDroidStorage

[ "${1:-}" != deb ] || python3 tools/deb.py istorage iStorage "Per-app storage management in Settings > General > iPhone Storage" iDroidStorage --
