#!/bin/zsh
set -euo pipefail
cd "${0:A:h}"
ROOT="$PWD"
SDK="${MACKERNELSDK:?Set MACKERNELSDK to the MacKernelSDK checkout}"
SRC="$ROOT/Source/VoodooI2C Satellites/VoodooI2CHID/VoodooI2CHID"
CLANG=/Library/Developer/CommandLineTools/usr/bin/clang
mkdir -p objects candidate/VoodooI2CHID.kext/Contents/MacOS
flags=(-arch x86_64 -mmacosx-version-min=10.11 -mkernel -nostdinc -isystem "$SDK/Headers" -isystem "$SDK/Headers/iokit" -isystem "$SDK/Headers/libkern" -DKERNEL -DKERNEL_PRIVATE -DDRIVER_PRIVATE -DAPPLE -D__APPLE__ -fno-common -fno-builtin -fno-stack-protector -mno-red-zone -msoft-float -mno-sse -mno-sse2 -O2 -fvisibility=hidden)
for src in "$SRC"/**/*.cpp; do
 name="${src:t:r}"
 "$CLANG" "${flags[@]}" -std=gnu++11 -fapple-kext -fno-rtti -fno-exceptions -c "$src" -o "objects/$name.o"
done
cat > objects/module.c <<'C'
#include <mach/mach_types.h>
#include <mach/kmod.h>
extern kern_return_t _start(kmod_info_t *, void *);
extern kern_return_t _stop(kmod_info_t *, void *);
KMOD_EXPLICIT_DECL(com.alexandred.VoodooI2CHID, "1.0.1d2", _start, _stop)
__attribute__((visibility("hidden"))) kmod_start_func_t *_realmain = 0;
__attribute__((visibility("hidden"))) kmod_stop_func_t *_antimain = 0;
__attribute__((visibility("hidden"))) int _kext_apple_cc = __APPLE_CC__;
C
"$CLANG" "${flags[@]}" -fvisibility=default -c objects/module.c -o objects/module.o
"$CLANG" -arch x86_64 -mmacosx-version-min=10.11 -nostdlib -Wl,-kext -Wl,-no_fixup_chains -Wl,-undefined,dynamic_lookup objects/*.o -L"$SDK/Library/x86_64" -lkmod -o candidate/VoodooI2CHID.kext/Contents/MacOS/VoodooI2CHID
cp "$ROOT/VoodooI2CHID.kext/Contents/Info.plist" candidate/VoodooI2CHID.kext/Contents/Info.plist
/usr/libexec/PlistBuddy -c 'Set :CFBundleVersion 1.0.1d2' candidate/VoodooI2CHID.kext/Contents/Info.plist
/usr/libexec/PlistBuddy -c 'Set :CFBundleShortVersionString 1.0.1' candidate/VoodooI2CHID.kext/Contents/Info.plist
/usr/libexec/PlistBuddy -c 'Set :LocalBackportSource VoodooI2CHID a478fd6 + PR82 476c90ac + PR78 readiness guards 338ad7f' candidate/VoodooI2CHID.kext/Contents/Info.plist
/usr/bin/codesign --force --sign - candidate/VoodooI2CHID.kext
/usr/bin/codesign --verify --strict candidate/VoodooI2CHID.kext
